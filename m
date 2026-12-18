From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] nfs-utils: enable strictDeps
Date: Fri, 18 Dec 2026 23:04:02 +0000
Message-ID: <604439.patch.6fa529c781a4@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/6fa529c781a404cbc351d7473ce79400f0437722
X-GitHub-Login: Merded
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
