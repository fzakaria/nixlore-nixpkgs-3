From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] gnutls: reduce leancrypto's closure impact
Date: Sat, 12 Dec 2026 15:20:46 +0000
Message-ID: <601400.patch.85b7dcd898b6@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/85b7dcd898b611b371f2509f22f7e90084775423
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152046.gqFxM65xgoKDkEnF-pLaLu3uFcB3q4jQItavVUpTObQ@z>

Now the impact on the full runtime closure
is ~0.7 MiB instead of dozens of MiB.
---
 pkgs/by-name/gn/gnutls/package.nix     | 5 +++++
 pkgs/by-name/le/leancrypto/package.nix | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
index 3dc147aeb404..fb503859d72e 100644
--- a/pkgs/by-name/gn/gnutls/package.nix
+++ b/pkgs/by-name/gn/gnutls/package.nix
@@ -181,6 +181,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ nettle ];
 
+  # We use static linking, as it leads to smaller runtime closure in a simple way.
+  # GnuTLS only pulls a small part of leancrypto functionality and only temporarily:
+  # https://gitlab.com/gnutls/gnutls/-/merge_requests/1925
+  disallowedReferences = lib.optional withLeancrypto leancrypto;
+
   strictDeps = true;
 
   inherit doCheck;
diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
index 035184be4a93..0e15db46acf2 100644
--- a/pkgs/by-name/le/leancrypto/package.nix
+++ b/pkgs/by-name/le/leancrypto/package.nix
@@ -57,6 +57,11 @@ stdenv.mkDerivation rec {
 
   __structuredAttrs = true;
 
+  # Force static linking to optimize closure; see gnutls.
+  postInstall = ''
+    rm "$out"/lib/*.so*
+  '';
+
   meta = {
     homepage = "https://leancrypto.org/";
     description = "Lean cryptographic library usable for bare-metal environments";
