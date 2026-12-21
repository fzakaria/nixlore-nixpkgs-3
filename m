From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] styluslabs-write: src: simplify fetching with postCheckout
Date: Mon, 21 Dec 2026 21:33:46 +0000
Message-ID: <605724.patch.988d082c375c@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/988d082c375ca919a73b4548df7a0ed8bf6679c3
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/styluslabs-write/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
index d5bcfbdef7e7..0366b3fd914f 100644
--- a/pkgs/by-name/st/styluslabs-write/package.nix
+++ b/pkgs/by-name/st/styluslabs-write/package.nix
@@ -23,10 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-m0Z4UI5J2ZOLx/VP/mjbVL4iJNOmHBOTdxi6PkwYo9I=";
     fetchSubmodules = true;
     deepClone = true;
-    postFetch = ''
+    leaveDotGit = false;
+    postCheckout = ''
       git --git-dir=$out/.git rev-parse --short HEAD > $out/GITREV
       git --git-dir=$out/.git rev-list --count HEAD > $out/GITCOUNT
-      find "$out" -name .git -prune -exec rm -rf {} \+
     '';
   };
 
