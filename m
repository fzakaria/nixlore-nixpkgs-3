From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] home-manager:corrected style
Date: Wed, 11 Oct 2017 22:15:04 +0000
Message-ID: <30330.patch.8ba84deeaa18@nixpkgs.nixlore.dev>
In-Reply-To: <30330@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330/commits/8ba84deeaa189d8f12a4e25db20462616fc6337c
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-manager/default.nix                  | 22 +++++++------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/package-management/home-manager/default.nix b/pkgs/tools/package-management/home-manager/default.nix
index 697c502b9ce9..8eb266a9e654 100644
--- a/pkgs/tools/package-management/home-manager/default.nix
+++ b/pkgs/tools/package-management/home-manager/default.nix
@@ -1,38 +1,31 @@
-#Taken directly from
+#Adapted from
 #https://github.com/rycee/home-manager/blob/9c1b3735b402346533449efc741f191d6ef578dd/home-manager/default.nix
 
-{ bash, coreutils, less, stdenv, makeWrapper, fetchFromGitHub
-
-  # Extra path to the Home Manager modules. If set then this path will
-  # be tried before `$HOME/.config/nixpkgs/home-manager/modules` and
-  # `$HOME/.nixpkgs/home-manager/modules`.
-}:
+{ bash, coreutils, less, stdenv, makeWrapper, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
+
   name = "home-manager-${version}";
   version = "2017-12-7";
+
   src = fetchFromGitHub{
     owner = "rycee";
     repo = "home-manager";
     rev = "0be32c9d42e3a8739263ae7886dc2448c833c19c";
     sha256 = "06lmnzlf5fmiicbgai27ad9m3bj980xf8ifdpc5lzbsy77pfcfap";
   };
+
   nativeBuildInputs = [ makeWrapper ];
   dontBuild = true;
 
-  installPhase = let
-    dot = "${src}/home-manager/home-manager" ;
-
-  in ''
-    install -v -D -m755 ${dot} $out/bin/home-manager
+  installPhase = ''
+    install -v -D -m755 ${src}/home-manager/home-manager $out/bin/home-manager
 
     substituteInPlace $out/bin/home-manager \
       --subst-var-by bash "${bash}" \
       --subst-var-by coreutils "${coreutils}" \
       --subst-var-by less "${less}" \
       --subst-var-by HOME_MANAGER_PATH '${src}'
-
-
   '';
 
   meta = with stdenv.lib; {
@@ -41,4 +34,5 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     license = licenses.mit;
   };
+
 }
