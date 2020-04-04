From: "Eric Litak" <elitak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/video/vcs/default.nix
Date: Sat, 04 Apr 2020 22:12:49 +0000
Message-ID: <84287.patch.52437185f150@nixpkgs.nixlore.dev>
In-Reply-To: <84287@nixpkgs.nixlore.dev>
References: <84287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84287/commits/52437185f150b632eac4951ecbe551035fadfcc4
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: symphorien <symphorien@users.noreply.github.com>
---
 pkgs/applications/video/vcs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/vcs/default.nix b/pkgs/applications/video/vcs/default.nix
index 343c2f8b1ecc..97293d3dc0ac 100644
--- a/pkgs/applications/video/vcs/default.nix
+++ b/pkgs/applications/video/vcs/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
 
   unpackCmd = "mkdir src; cp $curSrc src/vcs";
   patches = [ ./fonts.patch ];
-  buildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper ];
   doBuild = false;
 
   inherit dejavu_fonts;
