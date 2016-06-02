From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/29] goPackages.gx: change buildInputs to propagatedBuildInputs
Date: Thu, 02 Jun 2016 00:12:17 +0000
Message-ID: <15914.patch.b0343195da42@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/b0343195da42e19e90a326d591ed844533258205
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gx-go uses this a library
---
 pkgs/top-level/go-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 0f6682b80414..1315d7f3f9cd 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2473,7 +2473,7 @@ let
         --replace "github.com/ipfs/go-ipfs/Godeps/_workspace/src/github.com/jbenet/go-random" \
                   "github.com/jbenet/go-random"
     '';
-    buildInputs = [
+    propagatedBuildInputs = [
       go-homedir semver cli-go go-git-ignore stump go-random
       go-multiaddr go-multiaddr-net go-ipfs-api go-random-files
     ];
