From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nbd: enable strictDeps, structuredAttrs
Date: Thu, 10 Dec 2026 00:07:22 +0000
Message-ID: <600106.patch.543fa2676923@nixpkgs.nixlore.dev>
In-Reply-To: <600106@nixpkgs.nixlore.dev>
References: <600106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600106/commits/543fa2676923e2a198236bea8428f186f7bc0ec0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210000722.m_C_FGybvo7ROvS3EvkjSQzNGjSRZlY6WRp1ehGvYZo@z>

---
 pkgs/by-name/nb/nbd/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nb/nbd/package.nix b/pkgs/by-name/nb/nbd/package.nix
index 5788eaf9d506..730b5f02bd78 100644
--- a/pkgs/by-name/nb/nbd/package.nix
+++ b/pkgs/by-name/nb/nbd/package.nix
@@ -67,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     which
   ];
 
+  strictDeps = true;
+
   configureFlags = [
     "--sysconfdir=/etc"
   ];
@@ -82,6 +84,8 @@ stdenv.mkDerivation (finalAttrs: {
     test = nixosTests.nbd;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://nbd.sourceforge.io/";
     description = "Map arbitrary files as block devices over the network";
