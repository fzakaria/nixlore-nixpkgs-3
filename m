From: "axodentally" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] teamviewer: add daemon startup regression test
Date: Mon, 14 Dec 2026 19:38:51 +0000
Message-ID: <602438.patch.64f3d1344d6a@nixpkgs.nixlore.dev>
In-Reply-To: <602438@nixpkgs.nixlore.dev>
References: <602438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602438/commits/64f3d1344d6ab5db88450c62b231b3bcef655ada
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: GPT-6.2-sol
(cherry picked from commit 3a9f564b684547841c869af7fcfb16dcbb0646db)
---
 nixos/tests/all-tests.nix              |  1 +
 nixos/tests/teamviewer.nix             | 28 ++++++++++++++++++++++++++
 pkgs/by-name/te/teamviewer/package.nix |  2 ++
 3 files changed, 31 insertions(+)
 create mode 100644 nixos/tests/teamviewer.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3811aa921a09..64b84247f631 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1698,6 +1698,7 @@ in
   taskserver = runTest ./taskserver.nix;
   tayga = runTest ./tayga.nix;
   tdarr = runTest ./tdarr.nix;
+  teamviewer = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./teamviewer.nix;
   technitium-dns-server = runTest ./technitium-dns-server.nix;
   teeworlds = runTest ./teeworlds.nix;
   telegraf = runTest ./telegraf.nix;
diff --git a/nixos/tests/teamviewer.nix b/nixos/tests/teamviewer.nix
new file mode 100644
index 000000000000..5684fe8d62fe
--- /dev/null
+++ b/nixos/tests/teamviewer.nix
@@ -0,0 +1,28 @@
+{
+  name = "teamviewer";
+
+  node.pkgsReadOnly = false;
+  nodes.machine = {
+    nixpkgs.config.allowUnfreePackages = [ "teamviewer" ];
+    services.teamviewer.enable = true;
+  };
+
+  testScript = ''
+    from datetime import timedelta
+
+    timeout = timedelta(seconds=30)
+    get_owner = (
+        "busctl --system call org.freedesktop.DBus /org/freedesktop/DBus "
+        "org.freedesktop.DBus GetNameOwner s com.teamviewer.TeamViewer.Daemon"
+    )
+
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("teamviewerd.service", timeout=timeout)
+    old_owner = machine.wait_until_succeeds(get_owner, timeout=timeout).strip()
+
+    machine.succeed("systemctl restart teamviewerd.service")
+    machine.wait_for_unit("teamviewerd.service", timeout=timeout)
+    new_owner = machine.wait_until_succeeds(get_owner, timeout=timeout).strip()
+    t.assertNotEqual(old_owner, new_owner, "teamviewerd reused its D-Bus connection after restart")
+  '';
+}
diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
index 322df40348a1..f5f7fc337b11 100644
--- a/pkgs/by-name/te/teamviewer/package.nix
+++ b/pkgs/by-name/te/teamviewer/package.nix
@@ -29,6 +29,7 @@
   icu63,
   nss,
   pipewire,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -188,6 +189,7 @@ stdenv.mkDerivation (finalAttrs: {
   preferLocalBuild = true;
 
   passthru.updateScript = ./update-teamviewer.sh;
+  passthru.tests.daemon = nixosTests.teamviewer;
 
   meta = {
     homepage = "https://www.teamviewer.com";
