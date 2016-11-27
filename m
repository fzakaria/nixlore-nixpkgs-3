From: "Alex Ivanov" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] genymotion: 2.7.2 -> 2.8.0
Date: Sun, 27 Nov 2016 10:36:12 +0000
Message-ID: <20749.patch.af1dacc2c33c@nixpkgs.nixlore.dev>
In-Reply-To: <20749@nixpkgs.nixlore.dev>
References: <20749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20749/commits/af1dacc2c33ce97fbd36a4856afcc3297c8645e1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/genymotion/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/mobile/genymotion/default.nix b/pkgs/development/mobile/genymotion/default.nix
index d5f1b09a9468..745111171bb6 100644
--- a/pkgs/development/mobile/genymotion/default.nix
+++ b/pkgs/development/mobile/genymotion/default.nix
@@ -11,11 +11,11 @@ let
 in
 stdenv.mkDerivation rec {
   name = "genymotion-${version}";
-  version = "2.7.2";
+  version = "2.8.0";
   src = requireFile {
-    url = https://www.genymotion.com/account/login/;
+    url = https://www.genymotion.com/download/;
     name = "genymotion-${version}-linux_x64.bin";
-    sha256 = "0j1dzry6wf6cw3yr318z81rmj79r6w5l6vpilm7m9h786jrgywa1";
+    sha256 = "0lvfdlpmmsyq2i9gs4mf6a8fxkfimdr4rhyihqnfhjij3fzxz4lk";
   };
 
   buildInputs = [ makeWrapper which xdg_utils ];
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
      '';
     homepage = https://www.genymotion.com/;
     license = stdenv.lib.licenses.unfree;
-    platforms = stdenv.lib.platforms.linux;
+    platforms = ["x86_64-linux"];
     maintainers = [ stdenv.lib.maintainers.puffnfresh ];
   };
 }
