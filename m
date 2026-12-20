From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbsd.include: fix LibreSSL header generation
Date: Sun, 20 Dec 2026 20:25:17 +0000
Message-ID: <605187.patch.6b783d14889f@nixpkgs.nixlore.dev>
In-Reply-To: <605187@nixpkgs.nixlore.dev>
References: <605187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605187/commits/6b783d14889f8efc9c630514d95d8453e00255de
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/os-specific/bsd/openbsd/pkgs/include/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/include/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/include/package.nix
index 019f428713ff..b29bd81fa65b 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/include/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/include/package.nix
@@ -7,6 +7,7 @@
   rpcgen,
   mtree,
   pax,
+  perl,
   buildPackages,
 }:
 mkDerivation {
@@ -44,13 +45,23 @@ mkDerivation {
     mtree
     openbsdSetupHook
     pax
+    perl
     rpcgen
   ];
 
+  postPatch = ''
+    substituteInPlace lib/libcrypto/Makefile --replace-fail /usr/bin/perl perl
+  '';
+
   makeFlags = [
     "RPCGEN_CPP=${buildPackages.stdenv.cc.cc}/bin/cpp"
     "-B"
   ];
 
   headersOnly = true;
+
+  # The includes loop ignores errors from individual libraries.
+  postIncludes = ''
+    test -s "$out/include/openssl/obj_mac.h"
+  '';
 }
