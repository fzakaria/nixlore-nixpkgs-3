From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] home-manager: 2017-10-11 -> 2017-11-22
Date: Wed, 11 Oct 2017 22:15:01 +0000
Message-ID: <30330.patch.a80e7c78c1b6@nixpkgs.nixlore.dev>
In-Reply-To: <30330@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330/commits/a80e7c78c1b6c486d2a92eee4a7fcc41d4787967
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/home-manager/default.nix   | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/package-management/home-manager/default.nix b/pkgs/tools/package-management/home-manager/default.nix
index 8140593e6bf7..21c1dcc30900 100644
--- a/pkgs/tools/package-management/home-manager/default.nix
+++ b/pkgs/tools/package-management/home-manager/default.nix
@@ -7,16 +7,20 @@
   # be tried before `$HOME/.config/nixpkgs/home-manager/modules` and
   # `$HOME/.nixpkgs/home-manager/modules`.
 , modulesPath ? null
+  # Extra path to Home Manager. If set then this path will be tried
+  # before `$HOME/.config/nixpkgs/home-manager` and
+  # `$HOME/.nixpkgs/home-manager`.
+, confPath ? ""
 }:
 
 stdenv.mkDerivation rec {
   name = "home-manager-${version}";
-  version = "2017-10-11";
+  version = "2017-11-22";
   src = fetchFromGitHub{
     owner = "rycee";
     repo = "home-manager";
-    rev = "7e6f3364bcf0a0ec838aa4853f550a9a7b5ed027";
-    sha256 = "04wl0jpha19fsnyc5a8y4pkss9by468k0i5w5bjswnaz792yji6v";
+    rev = "3c875267afdac6348e5e7177df10364db8bb5edd";
+    sha256 = "0wz73dsjpa4847n3j24lm7s9il622pgmhrqmjibzka9bk5wl4wzs";
   };
   nativeBuildInputs = [ makeWrapper ];
   dontBuild = true;
@@ -32,8 +36,9 @@ stdenv.mkDerivation rec {
       --subst-var-by bash "${bash}" \
       --subst-var-by coreutils "${coreutils}" \
       --subst-var-by less "${less}" \
-      --subst-var-by MODULES_PATH '${mod}' \
-      --subst-var-by HOME_MANAGER_EXPR_PATH "${dot}.nix"
+      --subst-var-by MODULES_PATH '${mod}:${dot}.nix' \
+      --subst-var-by HOME_MANAGER_EXPR_PATH "${dot}.nix"\
+      --subst-var-by HOME_MANAGER_PATH '${confPath}'
 
   '';
 
