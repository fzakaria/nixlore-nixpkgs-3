From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-db: use in-process zlib reader for faster decompression
Date: Tue, 08 Dec 2026 17:41:10 +0000
Message-ID: <599501.patch.837f041068f4@nixpkgs.nixlore.dev>
In-Reply-To: <599501@nixpkgs.nixlore.dev>
References: <599501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599501/commits/837f041068f4cb16485ccc62f347d0fff7102518
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without in-process zlib decompression, man-db spawns as many gzip
instances as needed which takes a significan amount of time especially
when there are a lot of pages. (e.g. the linux manual)
This PR enables the in-process reader which shortened the time to
process from around a 1000s down to around 30s.

There was also a small bug related to newlines in upstream. The patch
includes the fix I have posted as a MR in upstream.
---
 pkgs/by-name/ma/man-db/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
index f29030ca7a7f..4254e2531859 100644
--- a/pkgs/by-name/ma/man-db/package.nix
+++ b/pkgs/by-name/ma/man-db/package.nix
@@ -2,6 +2,7 @@
   buildPackages,
   gdbm,
   fetchFromGitLab,
+  fetchpatch,
   autoconf,
   automake,
   flex,
@@ -21,6 +22,7 @@
   pkg-config,
   stdenv,
   util-linuxMinimal,
+  zlib,
   zstd,
 }:
 
@@ -62,12 +64,21 @@ stdenv.mkDerivation (finalAttrs: {
     gdbm
     groff # (Yes, 'groff' is both native and build input)
     libiconv'
+    zlib
   ]
   ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform libseccomp) [ libseccomp ];
   nativeCheckInputs = [ libiconv' ]; # for 'iconv' binary; make very sure it matches buildinput libiconv
 
   patches = [
     ./systemwide-man-db-conf.patch
+
+    # Preserve unterminated final lines in the zlib reader.
+    # https://gitlab.com/man-db/man-db/-/merge_requests/25
+    (fetchpatch {
+      name = "preserve-unterminated-final-lines.patch";
+      url = "https://gitlab.com/man-db/man-db/-/commit/81b381d0aff8fb3e033e4200ea52ac856d513351.patch";
+      hash = "sha256-GmB/juLLEq9Dox4nytnp4yuev1EPcX3v28vHI9qZsTk=";
+    })
   ];
 
   postPatch = ''
