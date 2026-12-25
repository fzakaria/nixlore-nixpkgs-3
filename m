From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firebase-tools: use nodejs_24
Date: Fri, 25 Dec 2026 01:16:54 +0000
Message-ID: <607099.patch.7ce69567c9ce@nixpkgs.nixlore.dev>
In-Reply-To: <607099@nixpkgs.nixlore.dev>
References: <607099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607099/commits/7ce69567c9ce6a615454178bf641fb9fb64feb57
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re2 1.24.0 fails to build on Node 26. Reported upstream to Google.
---
 pkgs/by-name/fi/firebase-tools/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fi/firebase-tools/package.nix b/pkgs/by-name/fi/firebase-tools/package.nix
index e06e3d499e5c..93953910f82e 100644
--- a/pkgs/by-name/fi/firebase-tools/package.nix
+++ b/pkgs/by-name/fi/firebase-tools/package.nix
@@ -6,6 +6,7 @@
   python3,
   xcbuild,
   nix-update-script,
+  nodejs_24,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -23,6 +24,8 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-ywqpWSDgu6c5hgO+CQ5pILWCRbsa9bJapNj7VBK+5kk=";
 
+  nodejs = nodejs_24;
+
   # No more package-lock.json in upstream src
   postPatch = ''
     cp ./npm-shrinkwrap.json ./package-lock.json
