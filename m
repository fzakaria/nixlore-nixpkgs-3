From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] krb5: fix build on OpenBSD
Date: Mon, 21 Dec 2026 06:13:22 +0000
Message-ID: <605356.patch.6d625d1256ba@nixpkgs.nixlore.dev>
In-Reply-To: <605356@nixpkgs.nixlore.dev>
References: <605356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605356/commits/6d625d1256ba460c6889a0034cd04f89e56e0081
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the upstream fixes for shared library linking and missing
ENODATA, replacing the existing FreeBSD ports patch.

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/kr/krb5/package.nix | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/kr/krb5/package.nix b/pkgs/by-name/kr/krb5/package.nix
index 14b515bffc41..82d6b2c3747a 100644
--- a/pkgs/by-name/kr/krb5/package.nix
+++ b/pkgs/by-name/kr/krb5/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
+  fetchpatch2,
   darwin,
   byacc, # can also use bison, but byacc has fewer dependencies
   keyutils,
@@ -43,14 +43,23 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-tGqZpeVuqPAn6TFd0KFJ83tyJX1Wxh1BXWKT1DZ09D0=";
   };
 
-  patches = lib.optionals stdenv.hostPlatform.isFreeBSD [
-    (fetchpatch {
-      name = "fix-missing-ENODATA.patch";
-      url = "https://cgit.freebsd.org/ports/plain/security/krb5-122/files/patch-lib_krad_packet.c?id=0501f716c4aff7880fde56e42d641ef504593b7d";
-      extraPrefix = "";
-      hash = "sha256-l8ev+WrDKbTqwgBRYhfJGELkCCE8mJTqVHFBvvCPvgE=";
-    })
-  ];
+  patches =
+    lib.optionals (stdenv.hostPlatform.isFreeBSD || stdenv.hostPlatform.isOpenBSD) [
+      (fetchpatch2 {
+        name = "fix-missing-ENODATA.patch";
+        url = "https://github.com/krb5/krb5/commit/757a1fe91a382db97745eebd6f92112832af9ac7.patch?full_index=1";
+        relative = "src";
+        hash = "sha256-s0lowy8Nd77w2+J99iTsHZjpvMizchAXPFuolN3yl0w=";
+      })
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isOpenBSD [
+      (fetchpatch2 {
+        name = "fix-openbsd-shared-linking.patch";
+        url = "https://github.com/krb5/krb5/commit/10fe553b980396721166fe3257ed2b0254019593.patch?full_index=1";
+        relative = "src";
+        hash = "sha256-pA7njf9eXzH1tkPuM/OqHuTsepTtvRlFFThJYYH5KW4=";
+      })
+    ];
 
   outputs = [
     "out"
