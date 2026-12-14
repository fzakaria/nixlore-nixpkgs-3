From: "Bram Buijs" <b.buijs@bb-open.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sssd: wait between restarts
Date: Mon, 14 Dec 2026 09:57:59 +0000
Message-ID: <602259.patch.7095fda04162@nixpkgs.nixlore.dev>
In-Reply-To: <602259@nixpkgs.nixlore.dev>
References: <602259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602259/commits/7095fda041626e45bc965ede85353492feaaf33e
X-GitHub-Login: brambuijs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sssd restarts with the default RestartSec of 100ms, so a start that
fails because a file it needs is missing (services.sssd.environmentFile,
a krb5_keytab) uses up the start limit of 5 starts in 50 seconds
within a second. The unit then fails with start-limit-hit and is never
tried again, even after the file appears. This is the normal case on
first boot for secrets that are deployed after the system is up, and
it leaves no directory user able to log in until someone restarts sssd
by hand.

Wait 10 seconds between restarts. That stays below the start limit,
so sssd keeps retrying until the file is there. The new test
sssd-late-environment-file boots without the file, writes it after
70 seconds and expects sssd to come up.
---
 nixos/modules/services/misc/sssd.nix       |  3 ++
 nixos/tests/all-tests.nix                  |  1 +
 nixos/tests/sssd-late-environment-file.nix | 39 ++++++++++++++++++++++
 pkgs/by-name/ss/sssd/package.nix           |  2 +-
 4 files changed, 44 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/sssd-late-environment-file.nix

diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index 83b0ed9d151c..6278f8455bcb 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -172,6 +172,9 @@ in
             "CAP_SETUID"
           ];
           Restart = "on-abnormal";
+          # The default of 100ms uses up the start limit below within a second
+          # when a file sssd needs, such as environmentFile, is not there yet.
+          RestartSec = "10s";
           StateDirectory = [
             (baseNameOf dataDir)
             "${baseNameOf dataDir}/conf.d"
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 20e00e396f2c..ea404999a3e9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1750,6 +1750,7 @@ in
   ssh-audit = runTest ./ssh-audit.nix;
   sshwifty = runTest ./web-apps/sshwifty/default.nix;
   sslh = runTest ./sslh.nix;
+  sssd-late-environment-file = runTest ./sssd-late-environment-file.nix;
   sssd-ldap = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./sssd-ldap.nix { };
   sssd-legacy-config = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./sssd-legacy-config.nix { };
   sstorytime = runTest ./sstorytime.nix;
diff --git a/nixos/tests/sssd-late-environment-file.nix b/nixos/tests/sssd-late-environment-file.nix
new file mode 100644
index 000000000000..82f9e9dcbc21
--- /dev/null
+++ b/nixos/tests/sssd-late-environment-file.nix
@@ -0,0 +1,39 @@
+# sssd boots without its environmentFile, as with a secret that is deployed
+# after the system is up. Once the file appears, sssd must start on its own,
+# also after the start limit window has passed.
+{ ... }:
+{
+  name = "sssd-late-environment-file";
+
+  nodes.machine.services.sssd = {
+    enable = true;
+    environmentFile = "/run/sssd-late.env";
+    config = ''
+      [sssd]
+      services = nss, pam
+      domains = shadowutils
+
+      [nss]
+
+      [pam]
+
+      [domain/shadowutils]
+      id_provider = proxy
+      proxy_lib_name = files
+      auth_provider = proxy
+      proxy_pam_target = sssd-shadowutils
+      proxy_fast_alias = True
+      description = $SSSD_LATE
+    '';
+  };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.fail("systemctl is-active sssd.service")
+    # Wait past the 50 s start limit window before the file appears.
+    machine.sleep(70)
+    print(machine.succeed("systemctl show -p ActiveState,SubState,Result sssd.service"))
+    machine.succeed("echo SSSD_LATE=present > /run/sssd-late.env")
+    machine.wait_for_unit("sssd.service", timeout=30)
+  '';
+}
diff --git a/pkgs/by-name/ss/sssd/package.nix b/pkgs/by-name/ss/sssd/package.nix
index 2946772f76cf..a1d27d0a85af 100644
--- a/pkgs/by-name/ss/sssd/package.nix
+++ b/pkgs/by-name/ss/sssd/package.nix
@@ -231,7 +231,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = {
-      inherit (nixosTests) sssd-ldap sssd-legacy-config;
+      inherit (nixosTests) sssd-late-environment-file sssd-ldap sssd-legacy-config;
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
     updateScript = nix-update-script { };
