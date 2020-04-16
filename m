From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nix-prefetch: use UTC
Date: Thu, 16 Apr 2020 11:20:15 +0000
Message-ID: <85367.patch.5894f3990c51@nixpkgs.nixlore.dev>
In-Reply-To: <85367@nixpkgs.nixlore.dev>
References: <85367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85367/commits/5894f3990c516dd547c98eb6b2735401264bbc0d
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-prefetch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix-prefetch/default.nix b/pkgs/tools/package-management/nix-prefetch/default.nix
index 5f6b0999ed38..1a750da69301 100644
--- a/pkgs/tools/package-management/nix-prefetch/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch/default.nix
@@ -47,7 +47,7 @@ in stdenv.mkDerivation rec {
   dontConfigure = true;
 
   buildPhase = ''
-    a2x -a revdate=$(date --date=@$(cat $src/.timestamp) +%d/%m/%Y) \
+    a2x -a revdate=$(date --utc --date=@$(cat $src/.timestamp) +%d/%m/%Y) \
       -f manpage doc/nix-prefetch.1.asciidoc
   '';
 
