From: =?utf-8?q?Janne_He=C3=9F?= <jannehess@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/auto-patchelf: Refactor elf detection
Date: Wed, 16 May 2018 15:34:06 +0000
Message-ID: <40598.patch.02fa61e45cf4@nixpkgs.nixlore.dev>
In-Reply-To: <40598@nixpkgs.nixlore.dev>
References: <40598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40598/commits/02fa61e45cf4ef5e7381ab49c3daf67e4b26482a
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old code was complaining about '--' not found, probably
the wrong shell was used. This fixes the errors.
---
 pkgs/build-support/setup-hooks/auto-patchelf.sh | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
index 0f9d7603d48f..5d8cda3c3699 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.sh
@@ -11,16 +11,13 @@ isExecutable() {
 }
 
 findElfs() {
-    find "$1" -type f -exec "$SHELL" -c '
-        while [ -n "$1" ]; do
-            mimeType="$(file -b -N --mime-type "$1")"
-            if [ "$mimeType" = application/x-executable \
-              -o "$mimeType" = application/x-sharedlib ]; then
-                echo "$1"
-            fi
-            shift
-        done
-    ' -- {} +
+    find "$1" -type f | while IFS='' read -r file; do
+        mimeType="$(file -b -N --mime-type "$file")"
+        if [ "$mimeType" = application/x-executable \
+            -o "${mimeType}" = application/x-sharedlib ]; then
+            echo "${file}"
+        fi
+    done
 }
 
 # We cache dependencies so that we don't need to search through all of them on
