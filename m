From: "Richard Larocque" <richard.larocque@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add a .desktop file for Loxodo
Date: Thu, 04 Jun 2015 06:50:06 +0000
Message-ID: <8168.patch.19108c1b6c6b@nixpkgs.nixlore.dev>
In-Reply-To: <8168@nixpkgs.nixlore.dev>
References: <8168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8168/commits/19108c1b6c6b8d0e1e67e3dc69f9a52d178840c8
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/loxodo/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/misc/loxodo/default.nix b/pkgs/applications/misc/loxodo/default.nix
index 81c6d3a4bc8b..05d29ce7e09d 100644
--- a/pkgs/applications/misc/loxodo/default.nix
+++ b/pkgs/applications/misc/loxodo/default.nix
@@ -16,6 +16,16 @@ py.buildPythonPackage rec {
 
   postInstall = ''
     mv $out/bin/loxodo.py $out/bin/loxodo
+    mkdir -p $out/share/applications
+    cat > $out/share/applications/loxodo.desktop <<EOF
+    [Desktop Entry]
+    Type=Application
+    Exec=$out/bin/loxodo
+    Icon=$out/lib/${python.libPrefix}/site-packages/resources/loxodo-icon.png
+    Name=Loxodo
+    GenericName=Password Vault
+    Categories=Application;Other;
+    EOF
   '';
 
   meta = with stdenv.lib; {
