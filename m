From: "Jacob Greenleaf" <jacob@jacobgreenleaf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keybase: add git-remote-keybase to build
Date: Thu, 20 Jun 2019 05:36:44 +0000
Message-ID: <63554.patch.faf12004d269@nixpkgs.nixlore.dev>
In-Reply-To: <63554@nixpkgs.nixlore.dev>
References: <63554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63554/commits/faf12004d269f26a30d0776d3543332ce5e2653d
X-GitHub-Login: jacob-pascual
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing keybase Nix package only builds the keybase binary.
This change also builds the git-remote-keybase tool to allow using
the git remote helper for keybase to clone encrypted repositories.
---
 pkgs/tools/security/keybase/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
index 02a322a18021..09a516b5aa54 100644
--- a/pkgs/tools/security/keybase/default.nix
+++ b/pkgs/tools/security/keybase/default.nix
@@ -8,7 +8,7 @@ buildGoPackage rec {
   version = "4.0.0";
 
   goPackagePath = "github.com/keybase/client";
-  subPackages = [ "go/keybase" ];
+  subPackages = [ "go/keybase" "go/kbfs/kbfsgit/git-remote-keybase" ];
 
   dontRenameImports = true;
 
