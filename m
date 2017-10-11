From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] home-manager: 2017-10-11 -> 2017-11-22,corrected envieroment variable HOME_MANAGER_PATH
Date: Wed, 11 Oct 2017 22:15:02 +0000
Message-ID: <30330.patch.db7286106734@nixpkgs.nixlore.dev>
In-Reply-To: <30330@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330/commits/db728610673460888f78555191a7f4d177027367
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/home-manager/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/home-manager/default.nix b/pkgs/tools/package-management/home-manager/default.nix
index 21c1dcc30900..5242f04cb515 100644
--- a/pkgs/tools/package-management/home-manager/default.nix
+++ b/pkgs/tools/package-management/home-manager/default.nix
@@ -10,7 +10,6 @@
   # Extra path to Home Manager. If set then this path will be tried
   # before `$HOME/.config/nixpkgs/home-manager` and
   # `$HOME/.nixpkgs/home-manager`.
-, confPath ? ""
 }:
 
 stdenv.mkDerivation rec {
@@ -38,7 +37,8 @@ stdenv.mkDerivation rec {
       --subst-var-by less "${less}" \
       --subst-var-by MODULES_PATH '${mod}:${dot}.nix' \
       --subst-var-by HOME_MANAGER_EXPR_PATH "${dot}.nix"\
-      --subst-var-by HOME_MANAGER_PATH '${confPath}'
+      --subst-var-by HOME_MANAGER_PATH '${src}'
+
 
   '';
 
