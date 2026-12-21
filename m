From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libidn2: fix shared library builds on OpenBSD
Date: Mon, 21 Dec 2026 07:11:37 +0000
Message-ID: <605365.patch.7b27d2462b23@nixpkgs.nixlore.dev>
In-Reply-To: <605365@nixpkgs.nixlore.dev>
References: <605365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605365/commits/7b27d2462b2343c48472b2cd797151f2cd116777
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/development/libraries/libidn2/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/libidn2/default.nix b/pkgs/development/libraries/libidn2/default.nix
index ae1893635c7d..7c1c412639ce 100644
--- a/pkgs/development/libraries/libidn2/default.nix
+++ b/pkgs/development/libraries/libidn2/default.nix
@@ -44,6 +44,14 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ libunistring ] ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
+  # Omit postPatch elsewhere to avoid rebuilding the Linux bootstrap.
+  # Point Libtool at the target's dynamic linker and create libidn2.so for LLD.
+  ${if stdenv.hostPlatform.isOpenBSD && !stdenv.hostPlatform.isStatic then "postPatch" else null} = ''
+    substituteInPlace configure \
+      --replace-fail /usr/libexec/ld.so ${stdenv.cc.bintools.dynamicLinker} \
+      --replace-fail '$versuffix $libname$shared_ext$versuffix' '$versuffix $libname$shared_ext'
+  '';
+
   __structuredAttrs = true;
 
   meta = {
