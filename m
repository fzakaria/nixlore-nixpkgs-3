From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] home-manager:2017-11-22 -> 2017-12-7
Date: Wed, 11 Oct 2017 22:15:03 +0000
Message-ID: <30330.patch.2f74b37c5217@nixpkgs.nixlore.dev>
In-Reply-To: <30330@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330/commits/2f74b37c52170b9b44dfe65672c72af0a37fdd0b
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/home-manager/default.nix     | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/package-management/home-manager/default.nix b/pkgs/tools/package-management/home-manager/default.nix
index 5242f04cb515..697c502b9ce9 100644
--- a/pkgs/tools/package-management/home-manager/default.nix
+++ b/pkgs/tools/package-management/home-manager/default.nix
@@ -6,27 +6,22 @@
   # Extra path to the Home Manager modules. If set then this path will
   # be tried before `$HOME/.config/nixpkgs/home-manager/modules` and
   # `$HOME/.nixpkgs/home-manager/modules`.
-, modulesPath ? null
-  # Extra path to Home Manager. If set then this path will be tried
-  # before `$HOME/.config/nixpkgs/home-manager` and
-  # `$HOME/.nixpkgs/home-manager`.
 }:
 
 stdenv.mkDerivation rec {
   name = "home-manager-${version}";
-  version = "2017-11-22";
+  version = "2017-12-7";
   src = fetchFromGitHub{
     owner = "rycee";
     repo = "home-manager";
-    rev = "3c875267afdac6348e5e7177df10364db8bb5edd";
-    sha256 = "0wz73dsjpa4847n3j24lm7s9il622pgmhrqmjibzka9bk5wl4wzs";
+    rev = "0be32c9d42e3a8739263ae7886dc2448c833c19c";
+    sha256 = "06lmnzlf5fmiicbgai27ad9m3bj980xf8ifdpc5lzbsy77pfcfap";
   };
   nativeBuildInputs = [ makeWrapper ];
   dontBuild = true;
 
   installPhase = let
     dot = "${src}/home-manager/home-manager" ;
-    mod = if modulesPath == null then "${src}/modules" else modulesPath;
 
   in ''
     install -v -D -m755 ${dot} $out/bin/home-manager
@@ -35,8 +30,6 @@ stdenv.mkDerivation rec {
       --subst-var-by bash "${bash}" \
       --subst-var-by coreutils "${coreutils}" \
       --subst-var-by less "${less}" \
-      --subst-var-by MODULES_PATH '${mod}:${dot}.nix' \
-      --subst-var-by HOME_MANAGER_EXPR_PATH "${dot}.nix"\
       --subst-var-by HOME_MANAGER_PATH '${src}'
 
 
