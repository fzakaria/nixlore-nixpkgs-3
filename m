From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cleanSource: filter out also nix result symlinks
Date: Fri, 10 Jun 2016 12:30:21 +0000
Message-ID: <16120.patch.a3d667eff40f@nixpkgs.nixlore.dev>
In-Reply-To: <16120@nixpkgs.nixlore.dev>
References: <16120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16120/commits/a3d667eff40f9e054716b48277f7caeb995cdd78
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index 8e58e4b6a9dd..eb4718296add 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -20,7 +20,9 @@ rec {
       lib.hasSuffix "~" baseName ||
       # Filter out generates files.
       lib.hasSuffix ".o" baseName ||
-      lib.hasSuffix ".so" baseName
+      lib.hasSuffix ".so" baseName ||
+      # Filter out nix-build result symlinks
+      (type == "symlink" && lib.hasPrefix "result" baseName)
     );
     in src: builtins.filterSource filter src;
 
