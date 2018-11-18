From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] Remove redundant chmod
Date: Sun, 18 Nov 2018 14:46:02 +0000
Message-ID: <50596.patch.7a5a370c2574@nixpkgs.nixlore.dev>
In-Reply-To: <50596@nixpkgs.nixlore.dev>
References: <50596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50596/commits/7a5a370c25743790786563aee6990bcaa0afbddd
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/androidndk-pkgs/androidndk-pkgs.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index d423ae5f1c42..e43dacce6250 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -125,9 +125,8 @@ rec {
     runCommand "bionic-prebuilt" {} ''
       mkdir -p $out
       cp -r ${includePath} $out/include
-      chmod u+w $out/include
-      cp -r ${asmIncludePath}/* $out/include
       chmod +w $out/include
+      cp -r ${asmIncludePath}/* $out/include
       ln -s ${libPath} $out/lib
     '';
 }
