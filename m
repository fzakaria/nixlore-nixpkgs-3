From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] ld-wrapper: Consider all shared library references
Date: Sat, 28 Oct 2017 00:07:01 +0000
Message-ID: <30882.patch.23eedcc604e6@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/23eedcc604e6174c26f1384007ebf1b1eb8e269b
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously ld-wrapper would only look for references to shared objects living in
/nix/store/*. However, However, some packages (libssh2) build non-installed
executables in their build trees which link against shared libraries in their
tree. Linking these breaks if we are so restrictive.
---
 pkgs/build-support/bintools-wrapper/ld-wrapper.sh | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index 5d9f9416cdb6..04cdf5e55dfb 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -120,7 +120,11 @@ then
                     -l?*)
                         libs["lib${p:2}.so"]=1
                         ;;
-                    "${NIX_STORE:-}"/*.so | "${NIX_STORE:-}"/*.so.*)
+                    # Note that we used to only look at shared libraries in /nix/store.
+                    # However, some packages (libssh2) build non-installed executables
+                    # in their build trees which link against shared libraries
+                    # in their tree. Linking these breaks if we are so restrictive.
+                    */*.so | */*.so.*)
                         # This is a direct reference to a shared library.
                         libDirs+=("${p%/*}")
                         libs["${p##*/}"]=1
