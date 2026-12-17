From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feyngame: simplify src fetching with postCheckout
Date: Thu, 17 Dec 2026 10:28:39 +0000
Message-ID: <603631.patch.5f9711b112e0@nixpkgs.nixlore.dev>
In-Reply-To: <603631@nixpkgs.nixlore.dev>
References: <603631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603631/commits/5f9711b112e01f0f72b8aed45e929fc23670f0a5
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use fetchgit's postCheckout hook to get Git metadata before the .git
directory entries are deleted, rather than using postFetch, which
requires using leaveDotGit then manually deleting the .git directory
entries as part of the hook.
---
 pkgs/by-name/fe/feyngame/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fe/feyngame/package.nix b/pkgs/by-name/fe/feyngame/package.nix
index fe636521a114..eb4f48ffaeca 100644
--- a/pkgs/by-name/fe/feyngame/package.nix
+++ b/pkgs/by-name/fe/feyngame/package.nix
@@ -5,7 +5,6 @@
   jdk,
   jre,
   desktop-file-utils,
-  git,
   nix-update-script,
 }:
 
@@ -17,11 +16,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "feyngame";
     repo = "FeynGame";
     tag = finalAttrs.version;
-    leaveDotGit = true; # the build script uses git log to find last commit date
     hash = "sha256-ySBEka978jRWRRI6WpKNEfwsB3kZMhOrcotbstTAhzQ=";
-    postFetch = ''
+    forceFetchGit = true;
+    postCheckout = ''
       git --git-dir=$out/.git log -1 --date=format:"%d.%m.%Y %H:%M:%S" --format="%ad" > $out/.gitdate
-      rm -rf $out/.git
     '';
   };
 
