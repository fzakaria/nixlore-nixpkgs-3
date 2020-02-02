From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: default unpack can unpack bzip2 as well
Date: Sun, 02 Feb 2020 22:15:59 +0000
Message-ID: <79127.patch.146b08fb9c0b@nixpkgs.nixlore.dev>
In-Reply-To: <79127@nixpkgs.nixlore.dev>
References: <79127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79127/commits/146b08fb9c0b2f96dcc72beb6f3891ee1a5e5b00
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `tar xf foo.bz2` will successfully decompress without explicitly passing
the tar options, just like the others in this list.

Since it often produces smaller archives without significantly increasing
compression or decompression time, we may want to use it more often.
---
 pkgs/stdenv/generic/setup.sh | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 5b8fdde57961..9b1d98d37a0e 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -806,20 +806,17 @@ _defaultUnpack() {
     local fn="$1"
 
     if [ -d "$fn" ]; then
-
         # We can't preserve hardlinks because they may have been
         # introduced by store optimization, which might break things
         # in the build.
         cp -pr --reflink=auto -- "$fn" "$(stripHash "$fn")"
-
     else
-
         case "$fn" in
             *.tar.xz | *.tar.lzma | *.txz)
                 # Don't rely on tar knowing about .xz.
                 xz -d < "$fn" | tar xf -
                 ;;
-            *.tar | *.tar.* | *.tgz | *.tbz2 | *.tbz)
+            *.tar | *.tar.* | *.tgz | *.tbz2 | *.tbz | *.bz2)
                 # GNU tar can automatically select the decompression method
                 # (info "(tar) gzip").
                 tar xf "$fn"
@@ -828,7 +825,6 @@ _defaultUnpack() {
                 return 1
                 ;;
         esac
-
     fi
 }
 
