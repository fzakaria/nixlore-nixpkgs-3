From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightdm: 1.16.5 -> 1.18.1
Date: Tue, 19 Apr 2016 20:55:42 +0000
Message-ID: <14834.patch.0fcdd2936051@nixpkgs.nixlore.dev>
In-Reply-To: <14834@nixpkgs.nixlore.dev>
References: <14834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14834/commits/0fcdd29360510964b8f4fd252c9c13b0b39a1d47
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/display-managers/lightdm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/display-managers/lightdm/default.nix b/pkgs/applications/display-managers/lightdm/default.nix
index 968dd7ab9912..c33d06e7822a 100644
--- a/pkgs/applications/display-managers/lightdm/default.nix
+++ b/pkgs/applications/display-managers/lightdm/default.nix
@@ -5,15 +5,15 @@
 }:
 
 let
-  ver_branch = "1.16";
-  version = "1.16.5";
+  ver_branch = "1.18";
+  version = "1.18.1";
 in
 stdenv.mkDerivation rec {
   name = "lightdm-${version}";
 
   src = fetchurl {
     url = "${meta.homepage}/${ver_branch}/${version}/+download/${name}.tar.xz";
-    sha256 = "1qb3gvwdm2rymwn8rb1qc4gyam226xmvy2fq5rvmrcmgxblmi34c";
+    sha256 = "1yl9zhn9l83bj5mbifkxfw15nqgsjzzhqcrgb81fr290wijqaj45";
   };
 
   patches = [ ./fix-paths.patch ];
