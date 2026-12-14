From: "axodentally" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] teamviewer: add daemon startup regression test
Date: Mon, 14 Dec 2026 16:32:36 +0000
Message-ID: <602385.patch.382e5752fddf@nixpkgs.nixlore.dev>
In-Reply-To: <602385@nixpkgs.nixlore.dev>
References: <602385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602385/commits/382e5752fddf69415d6263aa63802d2834e3bbc9
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT-6.2-sol
---
 nixos/tests/all-tests.nix              |  1 +
 nixos/tests/teamviewer.nix             | 28 ++++++++++++++++++++++++++
 pkgs/by-name/te/teamviewer/package.nix |  6 ++++++
 3 files changed, 35 insertions(+)
 create mode 100644 nixos/tests/teamviewer.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 20e00e396f2c..71eae710f574 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1907,6 +1907,7 @@ in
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
index f8c6d73f869c..cb347486b21a 100644
--- a/pkgs/by-name/te/teamviewer/package.nix
+++ b/pkgs/by-name/te/teamviewer/package.nix
@@ -29,6 +29,7 @@
   icu63,
   nss,
   pipewire,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -139,6 +140,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     sed -i "s,/opt/teamviewer,$out/share/teamviewer,g" $out/share/teamviewer/tv_bin/desktop/com.teamviewer.*.desktop
 
+    substituteInPlace "$out/share/teamviewer/tv_bin/desktop/teamvieweruri.desktop" \
+      --replace-fail '/opt/teamviewer/tv_bin/script/teamviewer --url "%u"' "$out/bin/teamviewer --url %u"
+    ln -s "$out/share/teamviewer/tv_bin/desktop/teamvieweruri.desktop" "$out/share/applications"
+
     substituteInPlace $out/share/teamviewer/tv_bin/script/tvw_aux \
       --replace '/lib64/ld-linux-x86-64.so.2' '${glibc.out}/lib/ld-linux-x86-64.so.2'
     substituteInPlace $out/share/teamviewer/tv_bin/script/tvw_config \
@@ -191,6 +196,7 @@ stdenv.mkDerivation (finalAttrs: {
   preferLocalBuild = true;
 
   passthru.updateScript = ./update-teamviewer.sh;
+  passthru.tests.daemon = nixosTests.teamviewer;
 
   meta = {
     homepage = "https://www.teamviewer.com";
