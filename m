From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsass: update to 3.6.3 and fix unpacking
Date: Fri, 01 May 2020 02:55:08 +0000
Message-ID: <86432.patch.5c10ded39a76@nixpkgs.nixlore.dev>
In-Reply-To: <86432@nixpkgs.nixlore.dev>
References: <86432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86432/commits/5c10ded39a76c6b897b7c5e8b2dded282ec56154
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libsass/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libsass/default.nix b/pkgs/development/libraries/libsass/default.nix
index 99cd2fb1c531..d6584432f4ba 100644
--- a/pkgs/development/libraries/libsass/default.nix
+++ b/pkgs/development/libraries/libsass/default.nix
@@ -9,10 +9,15 @@ stdenv.mkDerivation rec {
     repo = pname;
     rev = version;
     sha256 = "1q6lvd8sj5k5an32qir918pa5khhcb8h08dzrg1bcxmw7a23j514";
-    # Remove unicode file names which leads to different checksums on HFS+
+    # Exclude unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
-    extraPostFetch = ''
-      rm -r $out/test/e2e/unicode-pwd
+    # Or leads to a collision when moving the unpacked source
+    # from a tmpfs $TMPDIR to a ZFS Nix store using normalization=formD.
+    postFetch = ''
+      tar -C "$out" \
+       --strip-components=1 \
+       --exclude=test/e2e/unicode-pwd \
+       -xf "$downloadedFile"
     '';
   };
 
