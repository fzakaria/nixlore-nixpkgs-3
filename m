From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: -nostdlib doessn't mean not C++
Date: Sat, 18 Apr 2020 19:41:13 +0000
Message-ID: <85513.patch.ae175a8ff90e@nixpkgs.nixlore.dev>
In-Reply-To: <85513@nixpkgs.nixlore.dev>
References: <85513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85513/commits/ae175a8ff90ea876e109e3b26c91d73c0c3600ca
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was introduced in 87607af7a1bf35682f8ad206307ed46e8ead260a, which
made the wrapper aware of `-x <lang>` flags. I am not sure why this new
case was added, especially with the `-l` that looks like a mistake.

FWIW, https://github.com/briansmith/nostdlib is an example of writing C++
with -nosdlib.
---
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index ba3dfc96f5c4..3c9ad6846b77 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -60,8 +60,6 @@ while (( "$n" < "$nParams" )); do
         dontLink=1
     elif [[ "$p" = -x && "$p2" = c++* && "$isCpp" = 0 ]]; then
         isCpp=1
-    elif [ "$p" = -nostdlib ]; then
-        isCpp=-1
     elif [ "$p" = -nostdinc ]; then
         cppInclude=0
     elif [ "$p" = -nostdinc++ ]; then
