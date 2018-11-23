From: "Jordan Woehr" <jordan.woehr@hubh2o.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make it so the unpack phase can unpack tar files containing directories that do not have their execute bit set.
Date: Fri, 23 Nov 2018 17:07:04 +0000
Message-ID: <50961.patch.ee25e7cbf27d@nixpkgs.nixlore.dev>
In-Reply-To: <50961@nixpkgs.nixlore.dev>
References: <50961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50961/commits/ee25e7cbf27d6ff388b1d25f9cc0333133eb25e4
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 8af369b1d17d..1438911c8049 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -810,12 +810,12 @@ _defaultUnpack() {
         case "$fn" in
             *.tar.xz | *.tar.lzma | *.txz)
                 # Don't rely on tar knowing about .xz.
-                xz -d < "$fn" | tar xf -
+                xz -d < "$fn" | tar --delay-directory-restore -xf -
                 ;;
             *.tar | *.tar.* | *.tgz | *.tbz2 | *.tbz)
                 # GNU tar can automatically select the decompression method
                 # (info "(tar) gzip").
-                tar xf "$fn"
+                tar --delay-directory-restore -xf "$fn"
                 ;;
             *)
                 return 1
@@ -896,6 +896,11 @@ unpackPhase() {
 
     echo "source root is $sourceRoot"
 
+    # Make all directories enterable. This is required for archives that contain
+    # directories that do not have their execute bit set. This seems to occur
+    # most often when a tar is created in Windows.
+    find "$sourceRoot" -type d -exec chmod u+x {} \;
+
     # By default, add write permission to the sources.  This is often
     # necessary when sources have been copied from other store
     # locations.
