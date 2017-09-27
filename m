From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cleanSource now filters cmake cache
Date: Wed, 27 Sep 2017 01:34:17 +0000
Message-ID: <29828.patch.f34f5c4b851b@nixpkgs.nixlore.dev>
In-Reply-To: <29828@nixpkgs.nixlore.dev>
References: <29828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29828/commits/f34f5c4b851b7e5205d21d24f9de5cd15b8b84b2
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aka it will not fetch
- CMakeCache.txt
- CMakeFiles directory
---
 lib/sources.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index 0fd56d58ddd2..e4e21f7b1b19 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -23,7 +23,11 @@ rec {
     lib.hasSuffix ".o" baseName ||
     lib.hasSuffix ".so" baseName ||
     # Filter out nix-build result symlinks
-    (type == "symlink" && lib.hasPrefix "result" baseName)
+    (type == "symlink" && lib.hasPrefix "result" baseName) ||
+
+    # Filter out cmakefile
+    (type == "regular" && baseName == "CMakeCache.txt") ||
+    (type == "directory" && baseName == "CMakeFiles")
   );
 
   cleanSource = builtins.filterSource cleanSourceFilter;
