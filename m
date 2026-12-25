From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nfs-utils: enable strictDeps
Date: Fri, 25 Dec 2026 19:25:15 +0000
Message-ID: <607350.patch.fe33d787e832@nixpkgs.nixlore.dev>
In-Reply-To: <607350@nixpkgs.nixlore.dev>
References: <607350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607350/commits/fe33d787e83294112f783243420525b0593c1166
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfs-utils/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
index ce768c8d0425..65dbbac85563 100644
--- a/pkgs/by-name/nf/nfs-utils/package.nix
+++ b/pkgs/by-name/nf/nfs-utils/package.nix
@@ -5,6 +5,7 @@
   lib,
   pkg-config,
   util-linux,
+  bashNonInteractive,
   libcap,
   libtirpc,
   libevent,
@@ -69,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive
     libtirpc
     libcap
     libevent
@@ -87,6 +89,8 @@ stdenv.mkDerivation (finalAttrs: {
     cyrus_sasl
   ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   preConfigure = ''
