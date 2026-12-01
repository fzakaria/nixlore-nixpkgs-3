From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/limnoria: init
Date: Tue, 01 Dec 2026 00:05:12 +0000
Message-ID: <595870.patch.a1162382b26b@nixpkgs.nixlore.dev>
In-Reply-To: <595870@nixpkgs.nixlore.dev>
References: <595870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595870/commits/a1162382b26b52af8f9e6ceef7180e9988eda8da
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/limnoria.nix             | 36 ++++++++++++++++++++++++++++
 pkgs/by-name/li/limnoria/package.nix | 12 +++++++---
 3 files changed, 46 insertions(+), 3 deletions(-)
 create mode 100644 nixos/tests/limnoria.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7b784a585193..529b59d807d0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1061,6 +1061,7 @@ in
   lighttpd = runTest ./lighttpd.nix;
   limesurvey = runTest ./limesurvey.nix;
   limine = import ./limine { inherit lib runTest; };
+  limnoria = runTest ./limnoria.nix;
   linkding = runTest ./web-apps/linkding.nix;
   linkding-postgres = runTest ./web-apps/linkding-postgres.nix;
   linkwarden = runTest ./web-apps/linkwarden.nix;
diff --git a/nixos/tests/limnoria.nix b/nixos/tests/limnoria.nix
new file mode 100644
index 000000000000..8c0f4d3ca9c2
--- /dev/null
+++ b/nixos/tests/limnoria.nix
@@ -0,0 +1,36 @@
+{
+  name = "limnoria";
+
+  containers.machine = {
+    services.supybot = {
+      enable = true;
+      stateDir = "/var/lib/limnoria";
+      configFile = builtins.toFile "limnoria.cfg" ''
+        supybot.directories.backup: /var/lib/limnoria/backup
+        supybot.directories.conf: /var/lib/limnoria/conf
+        supybot.directories.data: /var/lib/limnoria/data
+        supybot.directories.data.tmp: /var/lib/limnoria/tmp
+        supybot.directories.data.web: /var/lib/limnoria/web
+        supybot.directories.log: /var/lib/limnoria/logs
+        supybot.networks: localhost
+        supybot.networks.localhost.servers: 127.0.0.1:6667
+        supybot.networks.localhost.ssl: False
+        supybot.networks.localhost.channels: #test
+        supybot.nick: testbot
+        supybot.user: Limnoria test bot
+      '';
+    };
+    services.solanum = {
+      enable = true;
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("supybot.service")
+    machine.wait_until_succeeds(
+        "journalctl -eu supybot | grep 'Join to #test on localhost synced'"
+    )
+
+    machine.log(machine.succeed("systemd-analyze security supybot.service | grep -v ✓"))
+  '';
+}
diff --git a/pkgs/by-name/li/limnoria/package.nix b/pkgs/by-name/li/limnoria/package.nix
index ce711f54cbf4..116b0ea11943 100644
--- a/pkgs/by-name/li/limnoria/package.nix
+++ b/pkgs/by-name/li/limnoria/package.nix
@@ -3,6 +3,7 @@
   fetchPypi,
   python3Packages,
   extraPackages ? ps: [ ],
+  nixosTests,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -46,9 +47,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "supybot"
   ];
 
-  passthru.PYTHONPATH = python3Packages.makePythonPath (
-    finalAttrs.passthru.dependencies ++ (extraPackages python3Packages)
-  );
+  passthru = {
+    PYTHONPATH = python3Packages.makePythonPath (
+      finalAttrs.passthru.dependencies ++ (extraPackages python3Packages)
+    );
+    tests = {
+      inherit (nixosTests) limnoria;
+    };
+  };
 
   meta = {
     description = "Multipurpose Python IRC bot, designed for flexibility and robustness.";
