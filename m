From: "Alec Snyder" <linuxbash8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] git-town: init at 7.2.0 fix array params
Date: Sun, 27 Jan 2019 21:37:13 +0000
Message-ID: <54732.patch.93379726fa17@nixpkgs.nixlore.dev>
In-Reply-To: <54732@nixpkgs.nixlore.dev>
References: <54732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54732/commits/93379726fa1780a866f8159de8e4ba9d61f935f6
X-GitHub-Login: allonsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/git-town/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/git-town/default.nix b/pkgs/tools/misc/git-town/default.nix
index f35c5ffc9eb4..3905b6992d8c 100644
--- a/pkgs/tools/misc/git-town/default.nix
+++ b/pkgs/tools/misc/git-town/default.nix
@@ -1,8 +1,5 @@
 { stdenv, buildGoPackage, fetchFromGitHub }: 
 
-let
-  version = "7.2.0";
-in
   buildGoPackage rec {
     name = "git-town-${version}";
     version = "7.2.0";
@@ -16,9 +13,7 @@ in
       sha256 = "0hr0c6iya34lanfhsg9kj03l4ajalcfxkbn4bgwh0749smhi6mrj";
     };
 
-    buildFlagsArray = ''
-    -ldflags=-X github.com/Originate/git-town/src/cmd.version=v${version} -X github.com/Originate/git-town/src/cmd.buildDate=nix
-    '';
+    buildFlagsArray = ["-ldflags=-X github.com/Originate/git-town/src/cmd.version=v${version} -X github.com/Originate/git-town/src/cmd.buildDate=nix"];
 
     meta = {
       description = "Generic, high-level git support for git-flow workflows";
