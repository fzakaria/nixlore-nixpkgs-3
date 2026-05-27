From: "Zack Weinberg" <zack@owlfolio.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/security/pam: additional test of unix_chkpwd
Date: Wed, 27 May 2026 16:00:51 +0000
Message-ID: <524904.patch.b39ad18ee776@nixpkgs.nixlore.dev>
In-Reply-To: <524904@nixpkgs.nixlore.dev>
References: <524904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524904/commits/b39ad18ee7760df4904eb68f6cfa55b9191a91f0
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test uses the “pamtester” utility to have an unprivileged user
reauthenticate themselves, which is the primary intended function
of the set-id “unix_chkpwd” helper binary.  Unlike the “pam-unix-chkpwd-ssh”
test, this one does fail when unix_chkpwd exists but isn’t intrinsically
privileged.
---
 nixos/tests/all-tests.nix                |   3 +-
 nixos/tests/pam/pam-unix-chkpwd-self.nix | 148 +++++++++++++++++++++++
 nixos/tests/pam/pam-unix-chkpwd-ssh.nix  | 117 ++++++++++++++++++
 nixos/tests/pam/pam-unix-chkpwd.nix      | 116 ------------------
 4 files changed, 267 insertions(+), 117 deletions(-)
 create mode 100644 nixos/tests/pam/pam-unix-chkpwd-self.nix
 create mode 100644 nixos/tests/pam/pam-unix-chkpwd-ssh.nix
 delete mode 100644 nixos/tests/pam/pam-unix-chkpwd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 457a98ec6d7a..525a27e966f5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1452,7 +1452,8 @@ in
   pam-pgsql = runTest ./pam/pam-pgsql.nix;
   pam-u2f = runTest ./pam/pam-u2f.nix;
   pam-u2f-polkit = runTest ./pam/pam-u2f-polkit.nix;
-  pam-unix-chkpwd = runTest ./pam/pam-unix-chkpwd.nix;
+  pam-unix-chkpwd-self = runTest ./pam/pam-unix-chkpwd-self.nix;
+  pam-unix-chkpwd-ssh = runTest ./pam/pam-unix-chkpwd-ssh.nix;
   pam-ussh = runTest ./pam/pam-ussh.nix;
   pam-zfs-key = runTest ./pam/zfs-key.nix;
   pangolin = runTest ./pangolin.nix;
diff --git a/nixos/tests/pam/pam-unix-chkpwd-self.nix b/nixos/tests/pam/pam-unix-chkpwd-self.nix
new file mode 100644
index 000000000000..babc2865864f
--- /dev/null
+++ b/nixos/tests/pam/pam-unix-chkpwd-self.nix
@@ -0,0 +1,148 @@
+# Test that an unprivileged user can reauthenticate *themselves* using
+# their own password, without the reauthenticating program needing to
+# be set-id itself.  This is the main function of the set-id unix_chkpwd(8)
+# helper binary.
+#
+# Note: this test validates the behavior of a set-id binary, and
+# therefore requires test VMs.
+
+{ lib, pkgs, ... }:
+let
+  # You would _think_ we could do this entirely in the top-level test script
+  # using machine.wait_until_tty_matches and .send_chars, but that has proven
+  # unreliable due to unrelated console spew from systemd's logs.  Thus, expect.
+  makeUserTestScript = pkgs.writeScript "pam-unix-chkpwd-tester" ''
+    #! ${pkgs.expect}/bin/expect -f
+    set pamtester {${pkgs.pamtester}/bin/pamtester}
+    set user [lindex $argv 0]
+    set password [lindex $argv 1]
+    set should_succeed [lindex $argv 2]
+
+    log_user 1
+    set junk 0
+    set success 0
+    set failure 0
+
+    spawn $pamtester login $user authenticate
+
+    # caution: this has to come after the spawn or it'll be ignored
+    expect_after {
+      -re {^[\r\n]+} { exp_continue }
+      -re {^.+} {
+        puts "ERROR: unexpected: $expect_out(buffer)"
+        set junk 1
+        exp_continue
+      }
+      eof {
+        puts "ERROR: unexpected EOF"
+        exit 1
+      }
+      timeout {
+        puts "ERROR: timed out waiting for next message"
+        exit 1
+      }
+    }
+
+    expect "^Password: $"
+    send "$password\n"
+
+    expect {
+      -re {^pamtester: successfully authenticated\M} {
+        set success 1
+        exp_continue
+      }
+      -re {^pamtester: Authentication failure\M} {
+        set failure 1
+        exp_continue
+      }
+      eof
+    }
+
+    set status [wait]
+    if { [llength $status] > 4 } {
+      if { [lindex $status 4] == "CHILDKILLED" } {
+        puts "ERROR: pamtester process killed by [lindex $status 5]"
+      } else {
+        puts "ERROR: strange wait status [lrange $status 4 end]"
+      }
+      exit 1
+    }
+    if { [lindex $status 2] == -1 } {
+      puts "ERROR: wait failed, errno=[lindex $status 3]"
+      exit 1
+    }
+
+    set exit_ok [expr [lindex $status 3] == 0]
+
+    if {$junk} {
+      exit 1
+    }
+    if {$success && $failure} {
+      puts "ERROR: got both success and failure messages"
+      exit 1
+    }
+    if {!$success && !$failure} {
+      puts "ERROR: got neither success nor failure messages"
+      exit 1
+    }
+    if {$should_succeed && ($failure || !$exit_ok)} {
+      puts "FAIL: authentication failed (should have succeeded)"
+      exit 1
+    }
+    if {!$should_succeed && ($success || $exit_ok)} {
+      puts "FAIL: authentication succeeded (should have failed)"
+      exit 1
+    }
+    puts "PASS"
+    exit 0
+  '';
+  correctPassword = "correct-password-for-alice";
+  wrongPassword = "wrong-password-for-alice";
+  makeTestVM =
+    mutableUsers: extraOptions:
+    lib.recursiveUpdate {
+      users.mutableUsers = mutableUsers;
+      users.users = {
+        alice = {
+          description = "Alice Normaluser";
+          isNormalUser = true;
+          password = correctPassword;
+        };
+      };
+    } extraOptions;
+in
+{
+  name = "pam-unix-chkpwd-self";
+
+  nodes = {
+    mutable-legacy = makeTestVM true { };
+    immutable-legacy = makeTestVM false { };
+    mutable-userborn = makeTestVM true { services.userborn.enable = true; };
+    immutable-userborn = makeTestVM false { services.userborn.enable = true; };
+    # tests with systemd.sysusers.enable = true are disabled because
+    # systemd-sysusers (currently) cannot create normal users.
+    #mutable-userborn = makeTestVM true { systemd.sysusers.enable = true; };
+    #immutable-userborn = makeTestVM false { systemd.sysusers.enable = true; };
+  };
+
+  testScript = ''
+    script = "${makeUserTestScript}"
+    correctPassword = "${correctPassword}"
+    wrongPassword = "${wrongPassword}"
+
+    for m in machines:
+      assert isinstance(m, QemuMachine)
+      m.start()
+      m.wait_for_unit("multi-user.target")
+
+      with subtest(f"{m.name}: correct password"):
+        m.succeed(
+          f"su -c '\"{script}\" alice {correctPassword} 1' -l alice 2>&1"
+        )
+
+      with subtest(f"{m.name}: wrong password"):
+        m.succeed(
+          f"su -c '\"{script}\" alice {wrongPassword} 0' -l alice 2>&1"
+        )
+  '';
+}
diff --git a/nixos/tests/pam/pam-unix-chkpwd-ssh.nix b/nixos/tests/pam/pam-unix-chkpwd-ssh.nix
new file mode 100644
index 000000000000..ecbc7c31d94f
--- /dev/null
+++ b/nixos/tests/pam/pam-unix-chkpwd-ssh.nix
@@ -0,0 +1,117 @@
+# Test that PAM is able to distinguish expired from active accounts
+# when invoked by ssh's sandboxed "preauth" process.  This is a
+# secondary function of the set-id unix_chkpwd(8) helper binary.
+#
+# Note: this test validates the behavior of a set-id binary, and
+# therefore requires test VMs.
+#
+# Note: this test assumes that the system clock within each test VM
+# is set to a date and time no earlier than 1970-01-03T00:00:01Z.
+
+{ lib, pkgs, ... }:
+let
+  testOnlySSHCredentials =
+    pkgs.runCommand "pam-unix-chkpwd-keygen"
+      {
+        nativeBuildInputs = [ pkgs.openssh ];
+      }
+      ''
+        mkdir -p $out
+        ssh-keygen -t ed25519 -N "" -f $out/alice
+      '';
+  makeTestScript = pkgs.writeShellScript "pam-unix-chkpwd-test-ssh" ''
+    set -xeuo pipefail
+
+    corebin='${pkgs.coreutils}/bin'
+    sshbin='${pkgs.openssh}/bin'
+    sshcreds='${testOnlySSHCredentials}'
+    toUser="$1"
+
+    if [ ! -f "$HOME/.ssh/config" ]; then
+      mkdir -p "$HOME/.ssh"
+      chmod 700 "$HOME/.ssh"
+      echo "StrictHostKeyChecking accept-new" > "$HOME/.ssh/config"
+      chmod 600 "$HOME/.ssh/config"
+    fi
+
+    eval $("$sshbin"/ssh-agent)
+    "$sshbin"/ssh-add "$sshcreds"/alice
+    "$sshbin"/ssh-add -l 1&>2
+
+    exec "$sshbin"/ssh -v "$toUser"@localhost "$corebin"/id
+  '';
+  makeTestVM =
+    mutableUsers: extraOptions:
+    lib.recursiveUpdate {
+      services.openssh.enable = true;
+      users.mutableUsers = mutableUsers;
+      users.users = {
+        alice = {
+          description = "This account will attempt to ssh to the other accounts.";
+          isNormalUser = true;
+          hashedPassword = ""; # ensure initial "su alice" succeeds
+        };
+        bob = {
+          description = "This account is active and should be ssh-able from alice.";
+          isNormalUser = true;
+          hashedPassword = null;
+          openssh.authorizedKeys.keyFiles = [
+            "${testOnlySSHCredentials}/alice.pub"
+          ];
+        };
+        carol = {
+          description = "This account is expired and should not be ssh-able from alice.";
+          isNormalUser = true;
+          hashedPassword = null;
+          openssh.authorizedKeys.keyFiles = [
+            "${testOnlySSHCredentials}/alice.pub"
+          ];
+          # The account expiration date is recorded in /etc/shadow as
+          # a count of days since 1970-01-01.  shadow(5) warns that an
+          # expiration date *of* 1970-01-01 (which translates to 0 in
+          # the expiration date field) cannot be used, as some systems
+          # interpret an explicit zero in this field as "no expiration date".
+          # shadow(5) does not say whether dates *before* 1970-01-01 are
+          # permissible.  Thus, we use 1970-01-02 (1 in the field) and rely
+          # on the system clock being set later than that.
+          expires = "1970-01-02";
+        };
+      };
+    } extraOptions;
+in
+{
+  name = "pam-unix-chkpwd-ssh";
+
+  nodes = {
+    mutable-legacy = makeTestVM true { };
+    immutable-legacy = makeTestVM false { };
+    # tests with services.userborn.enable = true are disabled because
+    # userborn currently ignores users.users.<name>.expires.
+    #mutable-userborn = makeTestVM true { services.userborn.enable = true; };
+    #immutable-userborn = makeTestVM false { services.userborn.enable = true; };
+    # tests with systemd.sysusers.enable = true are disabled because
+    # systemd-sysusers (currently) cannot create normal users.
+    #mutable-userborn = makeTestVM true { systemd.sysusers.enable = true; };
+    #immutable-userborn = makeTestVM false { systemd.sysusers.enable = true; };
+  };
+
+  testScript = ''
+    import re
+
+    testScript = "${makeTestScript}"
+    expectedBobOutput = re.compile(r"^uid=[0-9]+\(bob\) ", re.MULTILINE)
+
+    for m in machines:
+      m.start()
+      m.wait_for_unit("sshd.service")
+      m.wait_for_unit("systemd-user-sessions.service")
+
+      with subtest(f"{m.name}: alice should be able to ssh bob@localhost"):
+        bobOutput = m.succeed(f"su -c '\"{testScript}\" bob' -l alice")
+        log.debug(f"{m.name}: bob output: {bobOutput}")
+        t.assertIsNotNone(expectedBobOutput.search(bobOutput))
+
+      with subtest(f"{m.name}: alice should not be able to ssh carol@localhost"):
+        m.fail(f"su -c '\"{testScript}\" carol' -l alice")
+  '';
+}
diff --git a/nixos/tests/pam/pam-unix-chkpwd.nix b/nixos/tests/pam/pam-unix-chkpwd.nix
deleted file mode 100644
index 50db07738b84..000000000000
--- a/nixos/tests/pam/pam-unix-chkpwd.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-# Test that PAM is able to distinguish expired from active accounts
-# even when invoked from an unprivileged context (as is done by sshd).
-# This is the purpose of the set-id unix_chkpwd(8) helper binary.
-#
-# Note: this test validates the behavior of a set-id binary, and
-# therefore requires test VMs.
-#
-# Note: this test assumes that the system clock within each test VM
-# is set to a date and time no earlier than 1970-01-03T00:00:01Z.
-
-{ lib, pkgs, ... }:
-let
-  testOnlySSHCredentials =
-    pkgs.runCommand "pam-unix-chkpwd-keygen"
-      {
-        nativeBuildInputs = [ pkgs.openssh ];
-      }
-      ''
-        mkdir -p $out
-        ssh-keygen -t ed25519 -N "" -f $out/alice
-      '';
-  makeTestScript =
-    toUser:
-    pkgs.writeShellScript "pam-unix-chkpwd-test-ssh-to-${toUser}" ''
-      set -xeuo pipefail
-      sshbin=${pkgs.openssh}/bin
-
-      if [ ! -f "$HOME/.ssh/config" ]; then
-        mkdir -p "$HOME/.ssh"
-        chmod 700 "$HOME/.ssh"
-        echo "StrictHostKeyChecking accept-new" > "$HOME/.ssh/config"
-        chmod 600 "$HOME/.ssh/config"
-      fi
-
-      eval $($sshbin/ssh-agent)
-      $sshbin/ssh-add ${testOnlySSHCredentials}/alice
-      $sshbin/ssh-add -l &>2
-
-      exec $sshbin/ssh -v ${toUser}@localhost ${pkgs.coreutils}/bin/id
-    '';
-  makeTestVM =
-    mutableUsers: extraOptions:
-    lib.recursiveUpdate {
-      services.openssh.enable = true;
-      users.mutableUsers = mutableUsers;
-      users.users = {
-        alice = {
-          description = "This account will attempt to ssh to the other accounts.";
-          isNormalUser = true;
-          hashedPassword = ""; # ensure initial "su alice" succeeds
-        };
-        bob = {
-          description = "This account is active and should be ssh-able from alice.";
-          isNormalUser = true;
-          hashedPassword = null;
-          openssh.authorizedKeys.keyFiles = [
-            "${testOnlySSHCredentials}/alice.pub"
-          ];
-        };
-        carol = {
-          description = "This account is expired and should not be ssh-able from alice.";
-          isNormalUser = true;
-          hashedPassword = null;
-          openssh.authorizedKeys.keyFiles = [
-            "${testOnlySSHCredentials}/alice.pub"
-          ];
-          # The account expiration date is recorded in /etc/shadow as
-          # a count of days since 1970-01-01.  shadow(5) warns that an
-          # expiration date *of* 1970-01-01 (which translates to 0 in
-          # the expiration date field) cannot be used, as some systems
-          # interpret an explicit zero in this field as "no expiration date".
-          # shadow(5) does not say whether dates *before* 1970-01-01 are
-          # permissible.  Thus, we use 1970-01-02 (1 in the field) and rely
-          # on the system clock being set later than that.
-          expires = "1970-01-02";
-        };
-      };
-    } extraOptions;
-in
-{
-  name = "pam-unix-chkpwd";
-
-  nodes = {
-    mutable-legacy = makeTestVM true { };
-    immutable-legacy = makeTestVM false { };
-    # tests with services.userborn.enable = true are disabled because
-    # userborn currently ignores users.users.<name>.expires.
-    #mutable-userborn = makeTestVM true { services.userborn.enable = true; };
-    #immutable-userborn = makeTestVM false { services.userborn.enable = true; };
-    # tests with systemd.sysusers.enable = true are disabled because
-    # systemd-sysusers (currently) cannot create normal users.
-    #mutable-userborn = makeTestVM true { systemd.sysusers.enable = true; };
-    #immutable-userborn = makeTestVM false { systemd.sysusers.enable = true; };
-  };
-
-  testScript = ''
-    import re
-
-    testBobScript = "${makeTestScript "bob"}"
-    testCarolScript = "${makeTestScript "carol"}"
-    expectedBobOutput = re.compile(r"^uid=[0-9]+\(bob\) ", re.MULTILINE)
-
-    for m in machines:
-      m.start()
-      m.wait_for_unit("sshd.service")
-      m.wait_for_unit("systemd-user-sessions.service")
-
-      with subtest(f"{m.name}: alice should be able to ssh bob@localhost"):
-        bobOutput = m.succeed(f"su -c '{testBobScript}' -l alice")
-        log.debug(f"{m.name}: bob output: {bobOutput}")
-        t.assertIsNotNone(expectedBobOutput.search(bobOutput))
-
-      with subtest(f"{m.name}: alice should not be able to ssh carol@localhost"):
-        m.fail(f"su -c '{testCarolScript}' -l alice")
-  '';
-}
