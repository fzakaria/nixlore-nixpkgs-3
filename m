From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yarn2nix: JSON spec might not have name nor version
Date: Mon, 02 Jul 2018 11:51:06 +0000
Message-ID: <42869.patch.e55c6b71a269@nixpkgs.nixlore.dev>
In-Reply-To: <42869@nixpkgs.nixlore.dev>
References: <42869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42869/commits/e55c6b71a26905bccc093d05787dd7364756db1a
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn2nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix/default.nix
index e86c0aac2c99..a96ab2f14447 100644
--- a/pkgs/development/tools/yarn2nix/default.nix
+++ b/pkgs/development/tools/yarn2nix/default.nix
@@ -131,8 +131,8 @@ let
   }@attrs:
     let
       package = lib.importJSON packageJSON;
-      pname = package.name;
-      version = package.version;
+      pname = package.name or name;
+      version = package.version or attrs.version;
       deps = mkYarnModules {
         name = "${pname}-modules-${version}";
         preBuild = yarnPreBuild;
