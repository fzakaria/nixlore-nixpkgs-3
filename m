From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] ntirpc: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:59:08 +0000
Message-ID: <605516.patch.84ceaba77908@nixpkgs.nixlore.dev>
In-Reply-To: <605516@nixpkgs.nixlore.dev>
References: <605516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605516/commits/84ceaba779085502a66c0f60f4176cb99bc80b31
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/nt/ntirpc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nt/ntirpc/package.nix b/pkgs/by-name/nt/ntirpc/package.nix
index 899aa70125ce..d77d956e8f44 100644
--- a/pkgs/by-name/nt/ntirpc/package.nix
+++ b/pkgs/by-name/nt/ntirpc/package.nix
@@ -37,6 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
       "/etc/netconfig" "$out/etc/netconfig"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     krb5
@@ -48,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    "-DKRB5_C_CONFIG=${lib.getDev krb5}/bin/krb5-config"
     "-DUSE_MONITORING=ON"
     "-DUSE_RPC_RDMA=ON"
     "-DUSE_TLS=ON"
