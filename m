From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] nixosTests.selinux: init
Date: Thu, 26 Nov 2026 14:40:56 +0000
Message-ID: <593662.patch.019991712f28@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/019991712f28c9a78b8bd9ce7ef9356132ea5f99
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144056.g-wRVOloM5OS9CSDT__hrzk_fYsLmVsm3a5FB2isF5Y@z>

Add an end-to-end NixOS VM test exercising SELinux in enforcing mode
with a minimal monolithic policy compiled by checkpolicy.

The test covers:
- Stage-1 systemd policy loading in enforcing mode (systemd withSelinux).
- Extended attribute (security.selinux) file labeling via libselinux's
  setfilecon and getfilecon.
- systemd SELinuxContext= process transitions blocking a root (UID 0)
  service with no systemd sandboxing from reading
  /etc/ssh/ssh_host_ed25519_key, plus a compile-time neverallow check in
  policy.conf.
- OpenSSH built-in SELinux support (withSelinux = true,
  https://github.com/NixOS/nixpkgs/pull/570124, with UsePAM = false)
  transitioning an interactive login session into user_u:user_r:user_t.

Assisted-by: Antigravity 1.5.3 (Gemini 4 Neon).
---
 nixos/tests/all-tests.nix       |   1 +
 nixos/tests/selinux/default.nix | 151 ++++++++++++++++++++++++++++++++
 nixos/tests/selinux/policy.conf |  83 ++++++++++++++++++
 3 files changed, 235 insertions(+)
 create mode 100644 nixos/tests/selinux/default.nix
 create mode 100644 nixos/tests/selinux/policy.conf

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bf784cfdc28f..cce0adc919e6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1689,6 +1689,7 @@ in
   seatd = runTest ./seatd.nix;
   seerr = runTest ./seerr.nix;
   selfoss = runTest ./selfoss.nix;
+  selinux = runTest ./selinux;
   send = runTest ./send.nix;
   service-runner = runTest ./service-runner.nix;
   servo = runTest ./servo.nix;
diff --git a/nixos/tests/selinux/default.nix b/nixos/tests/selinux/default.nix
new file mode 100644
index 000000000000..547415d8003a
--- /dev/null
+++ b/nixos/tests/selinux/default.nix
@@ -0,0 +1,151 @@
+{ pkgs, lib, ... }:
+let
+  # Pin 33, supported by all Linux >= 5.7 kernels (including all NixOS
+  # LTS kernels).
+  policyVersion = 33;
+
+  compiledPolicy = pkgs.runCommand "selinux-test-policy" { } ''
+    mkdir -p "$out"
+    ${lib.getExe pkgs.checkpolicy} -c ${toString policyVersion} -U allow \
+      -o "$out/policy.${toString policyVersion}" ${./policy.conf}
+    : > "$out/file_contexts"
+  '';
+
+  inherit (import ../ssh-keys.nix pkgs)
+    snakeOilEd25519PrivateKey
+    snakeOilEd25519PublicKey
+    ;
+in
+{
+  name = "selinux";
+  meta.maintainers = with lib.maintainers; [ tomfitzhenry ];
+
+  nodes.machine =
+    { lib, ... }:
+    {
+      systemd.package = pkgs.systemd.override { withSelinux = true; };
+      services.openssh = {
+        enable = true;
+        package = pkgs.openssh.override { withSelinux = true; };
+        settings = {
+          PasswordAuthentication = false;
+          # Disable PAM so OpenSSH's built-in --with-selinux session transition
+          # runs directly without requiring pam_selinux wiring.
+          UsePAM = false;
+        };
+      };
+
+      security.lsm = [ "selinux" ];
+      boot.kernelParams = [ "enforcing=1" ];
+
+      boot.initrd.systemd.contents = {
+        "/etc/selinux/config".text = ''
+          SELINUX=enforcing
+          SELINUXTYPE=nixos-test
+        '';
+        "/etc/selinux/nixos-test/policy/policy.${toString policyVersion}".source =
+          "${compiledPolicy}/policy.${toString policyVersion}";
+        "/etc/selinux/nixos-test/contexts/files/file_contexts".source = "${compiledPolicy}/file_contexts";
+      };
+
+      environment.etc = {
+        "selinux/config".text = ''
+          SELINUX=enforcing
+          SELINUXTYPE=nixos-test
+        '';
+
+        "selinux/nixos-test/policy/policy.${toString policyVersion}".source =
+          "${compiledPolicy}/policy.${toString policyVersion}";
+
+        "selinux/nixos-test/contexts/files/file_contexts".source = "${compiledPolicy}/file_contexts";
+
+        "selinux/nixos-test/seusers".text = ''
+          __default__:user_u
+        '';
+
+        "selinux/nixos-test/contexts/default_contexts".text = ''
+          system_r:init_t	user_r:user_t
+        '';
+      };
+
+      users.users.alice = {
+        isNormalUser = true;
+        # With UsePAM = false, sshd rejects accounts locked with "!" in /etc/shadow.
+        hashedPassword = "*";
+        openssh.authorizedKeys.keys = [ snakeOilEd25519PublicKey ];
+      };
+
+      environment.systemPackages = [
+        pkgs.libselinux
+        pkgs.policycoreutils
+      ];
+
+      systemd.services.confined-allowed-read = {
+        description = "Confined service reading an allowed SELinux type";
+        serviceConfig = {
+          Type = "oneshot";
+          SELinuxContext = "system_u:system_r:confined_svc_t";
+          ExecStart = pkgs.writeShellScript "confined-allowed-read" ''
+            set -euo pipefail
+            ctx="$(${pkgs.libselinux}/bin/getpidcon $$)"
+            test "$ctx" = "system_u:system_r:confined_svc_t"
+            content="$(cat /var/lib/selinux-test/allowed.txt)"
+            test "$content" = "allowed-content"
+          '';
+        };
+      };
+
+      # Runs as root with no systemd sandboxing; only SELinux MAC
+      # prevents it from reading the SSH host private key labeled secret_t.
+      systemd.services.confined-secret-read = {
+        description = "Confined root service attempting to read SSH host private key";
+        serviceConfig = {
+          Type = "oneshot";
+          SELinuxContext = "system_u:system_r:confined_svc_t";
+          ExecStart = pkgs.writeShellScript "confined-secret-read" ''
+            set -euo pipefail
+            test "$(id -u)" -eq 0
+            cat /etc/ssh/ssh_host_ed25519_key
+          '';
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("sshd.service")
+
+    with subtest("SELinux policy loaded in stage-1 enforcing mode"):
+        assert machine.succeed("getenforce").strip() == "Enforcing"
+        assert machine.succeed("cat /sys/fs/selinux/enforce").strip() == "1"
+        pid1_ctx = machine.succeed("getpidcon 1").strip()
+        assert pid1_ctx == "system_u:system_r:init_t", f"unexpected PID 1 context: {pid1_ctx}"
+
+    with subtest("xattr labeling"):
+        machine.succeed("mkdir -p /var/lib/selinux-test")
+        machine.succeed("printf 'allowed-content' > /var/lib/selinux-test/allowed.txt")
+        machine.succeed("printf 'secret-content' > /var/lib/selinux-test/secret.txt")
+        machine.succeed(
+            "setfilecon system_u:object_r:allowed_t /var/lib/selinux-test/allowed.txt"
+        )
+        machine.succeed(
+            "setfilecon system_u:object_r:secret_t /var/lib/selinux-test/secret.txt"
+        )
+        machine.succeed(
+            "setfilecon system_u:object_r:secret_t /etc/ssh/ssh_host_ed25519_key"
+        )
+        label = machine.succeed("getfilecon /etc/ssh/ssh_host_ed25519_key").split()[-1]
+        assert label == "system_u:object_r:secret_t", f"unexpected xattr label: {label}"
+
+    with subtest("systemd SELinuxContext= blocks root from reading SSH host key"):
+        machine.succeed("systemctl start confined-allowed-read.service")
+        machine.fail("systemctl start confined-secret-read.service")
+
+    with subtest("openssh with SELinux transitions login session to user_t"):
+        machine.succeed("install -m 0600 ${snakeOilEd25519PrivateKey} /root/id_ed25519")
+        ssh_opts = "-n -i /root/id_ed25519 -o BatchMode=yes -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null"
+        ssh_ctx = machine.succeed(f"ssh {ssh_opts} alice@localhost 'getpidcon $$'").strip()
+        assert ssh_ctx == "user_u:user_r:user_t", f"unexpected SSH session context: {ssh_ctx}"
+        machine.fail(f"ssh {ssh_opts} alice@localhost cat /var/lib/selinux-test/secret.txt")
+  '';
+}
diff --git a/nixos/tests/selinux/policy.conf b/nixos/tests/selinux/policy.conf
new file mode 100644
index 000000000000..24b1e0b6ced3
--- /dev/null
+++ b/nixos/tests/selinux/policy.conf
@@ -0,0 +1,83 @@
+# Minimal SELinux policy for our tests.
+#
+# This is an initial MVP and can be superseded by a native Nix-to-CIL policy
+# once CIL support is in nixpkgs.
+
+class process
+class process2
+class file
+class dir
+class lnk_file
+class fd
+
+# Initial SIDs are matched by position in the kernel (1..7).
+sid kernel
+sid security
+sid unlabeled
+sid fs
+sid file
+sid file_labels
+sid init
+
+class process { fork transition dyntransition sigchld getattr setexec }
+class process2 { nnp_transition nosuid_transition }
+class file { read write open getattr map execute execute_no_trans entrypoint }
+class dir { search getattr open read }
+class lnk_file { read getattr }
+class fd { use }
+
+policycap nnp_nosuid_transition;
+
+type init_t;
+type unlabeled_t;
+type allowed_t;
+type secret_t;
+type confined_svc_t;
+type user_t;
+
+attribute all_types;
+typeattribute init_t all_types;
+typeattribute unlabeled_t all_types;
+typeattribute allowed_t all_types;
+typeattribute secret_t all_types;
+typeattribute confined_svc_t all_types;
+typeattribute user_t all_types;
+
+# PID 1 and unconfined OS plumbing.
+allow init_t all_types : { process process2 file dir lnk_file fd } *;
+
+# Confined service: may read allowed_t, denied secret_t.
+allow confined_svc_t self : { process dir lnk_file file fd } *;
+allow confined_svc_t init_t : { process fd } *;
+allow confined_svc_t unlabeled_t : { dir lnk_file file } *;
+allow confined_svc_t allowed_t : file { read open getattr };
+
+# Interactive SSH user session domain.
+allow user_t self : { process dir lnk_file file fd } *;
+allow user_t init_t : { process fd } *;
+allow user_t { unlabeled_t allowed_t } : { dir lnk_file file } *;
+
+# Compile-time invariant enforced by checkpolicy.
+neverallow { confined_svc_t user_t } secret_t : file { read open write };
+
+role object_r;
+role object_r types { unlabeled_t allowed_t secret_t };
+role system_r;
+role system_r types { init_t confined_svc_t };
+role user_r;
+role user_r types { user_t };
+allow system_r user_r;
+
+user system_u roles { system_r object_r };
+user user_u roles { user_r };
+
+sid kernel system_u:system_r:init_t
+sid security system_u:object_r:unlabeled_t
+sid unlabeled system_u:object_r:unlabeled_t
+sid fs system_u:object_r:unlabeled_t
+sid file system_u:object_r:unlabeled_t
+sid file_labels system_u:object_r:unlabeled_t
+sid init system_u:system_r:init_t
+
+fs_use_xattr ext4 system_u:object_r:unlabeled_t;
+fs_use_trans tmpfs system_u:object_r:unlabeled_t;
