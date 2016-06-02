From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/29] wip: goPackages.gx: add gxHelpers argument
Date: Thu, 02 Jun 2016 00:12:18 +0000
Message-ID: <15914.patch.e05679e6c3a5@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/e05679e6c3a578a38e251fbe702905c5715ad82c
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 1315d7f3f9cd..d2973c326309 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2462,7 +2462,7 @@ let
     ];
   };
 
-  gx = buildFromGitHub rec {
+  gx = {gxHelpers ? [ ] , ... }: buildFromGitHub rec {
     rev    = "v${version}";
     version = "0.7.0";
     owner  = "whyrusleeping";
@@ -2473,10 +2473,13 @@ let
         --replace "github.com/ipfs/go-ipfs/Godeps/_workspace/src/github.com/jbenet/go-random" \
                   "github.com/jbenet/go-random"
     '';
+    buildInputs = [ pkgs.makeWrapper ];
     propagatedBuildInputs = [
       go-homedir semver cli-go go-git-ignore stump go-random
       go-multiaddr go-multiaddr-net go-ipfs-api go-random-files
     ];
+    gxHelpersPaths = stdenv.lib.concatMapStringsSep ":" (from: from) gxHelpers;
+    postInstall = "wrapProgram $bin/bin/gx --prefix PATH ${gxHelpersPaths}";
   };
 
   ipfs = buildFromGitHub{
