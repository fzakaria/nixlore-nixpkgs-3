From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dpkg: simplify src fetching with postCheckout
Date: Thu, 17 Dec 2026 10:20:04 +0000
Message-ID: <603624.patch.2529d65373f6@nixpkgs.nixlore.dev>
In-Reply-To: <603624@nixpkgs.nixlore.dev>
References: <603624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603624/commits/2529d65373f6269eafa809cdb434ff7179ce9595
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use fetchgit's postCheckout hook to fix case sensitivity problems before
the .git directory entires are deleted, rather than using psotFetch,
which requires using leaveDotGit then manually deleting the .git
directory entry as part of the hook.

Sadly the postCheckout hook doesn't have access to functions from
stdenv's setup.sh, which means replacing `substituteInPlace` with a
`sed` command.
---
 pkgs/by-name/dp/dpkg/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dp/dpkg/package.nix b/pkgs/by-name/dp/dpkg/package.nix
index 6d370bbb7f06..49fa656c026f 100644
--- a/pkgs/by-name/dp/dpkg/package.nix
+++ b/pkgs/by-name/dp/dpkg/package.nix
@@ -26,16 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchgit {
     url = "https://git.launchpad.net/ubuntu/+source/dpkg";
     tag = "applied/${finalAttrs.version}";
-    leaveDotGit = true;
     # Fix filename conflict on case-insensitive filesystems
-    postFetch = ''
+    postCheckout = ''
       pushd $out
       git checkout HEAD -- scripts/t/Dpkg_BuildTree.t
       mv scripts/t/Dpkg_BuildTree.t scripts/t/Dpkg_BuildTreeC.t
-      substituteInPlace scripts/Makefile.am --replace-fail t/Dpkg_BuildTree.t t/Dpkg_BuildTreeC.t
-      substituteInPlace scripts/Makefile.in --replace-fail t/Dpkg_BuildTree.t t/Dpkg_BuildTreeC.t
+      sed -i 's|t/Dpkg_BuildTree\.t|t/Dpkg_BuildTreeC\.t|g' -- scripts/Makefile.am scripts/Makefile.in
       git checkout HEAD -- scripts/t/dpkg_buildtree.t
-      rm -rf .git
       popd
     '';
     hash = "sha256-8Joo/pcizlbtuuiUL8ev6/00ru+lh8/hzEPsO7fm2R0=";
