From: "Se De" <Sede7473@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] Add meta and minor improvements
Date: Mon, 25 Mar 2019 20:17:32 +0000
Message-ID: <58289.patch.8b1ffcca2b5c@nixpkgs.nixlore.dev>
In-Reply-To: <58289@nixpkgs.nixlore.dev>
References: <58289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58289/commits/8b1ffcca2b5c29c8c69639513c2e1cd2032cbf94
X-GitHub-Login: SomeDer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/colorls/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/colorls/default.nix b/pkgs/tools/misc/colorls/default.nix
index cc7b4154220d..34543d7e1c44 100644
--- a/pkgs/tools/misc/colorls/default.nix
+++ b/pkgs/tools/misc/colorls/default.nix
@@ -1,4 +1,4 @@
-{ buildRubyGem, ruby, fetchurl, fontconfig }:
+{ buildRubyGem, ruby, fetchurl, fontconfig, stdenv }:
 
 let
   gemName = "colorls";
@@ -47,10 +47,16 @@ buildRubyGem {
   inherit ruby gemName version;
   name = "${gemName}-${version}";
   source.sha256 = "ac553738fc05778a6683cd66ca533a879e521f8a3673e3fa2c0c9b5c40572194";
-  buildInputs = [ clocale filesize manpages rainbow fontconfig ];
+  buildInputs = [ clocale filesize manpages rainbow ];
   postInstall = ''
     mkdir -p $out/share/fonts
-    cp ${nerdFont} "$out/share/fonts/SauceCodeProNerdFontComplete.ttf"
-    ${fontconfig}/bin/fc-cache -fv || true
+    cp ${nerdFont} "$out/share/fonts/"
+    ${fontconfig}/bin/fc-cache -fv $out/share/fonts || true
   '';
+
+  meta = {
+    description = "A Ruby gem that colorizes the ls output with color and icons";
+    homepage = https://github.com/athityakumar/colorls;
+    license = stdenv.lib.licenses.mit;
+  };
 }
