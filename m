From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] drbd: enable structuredAttrs
Date: Mon, 28 Dec 2026 00:54:41 +0000
Message-ID: <608285.patch.ac8680c15596@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/ac8680c15596a88c22b6cbcb53ba6d17e7365df6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drbd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dr/drbd/package.nix b/pkgs/by-name/dr/drbd/package.nix
index d1b6a355d8e6..7bdba27411d8 100644
--- a/pkgs/by-name/dr/drbd/package.nix
+++ b/pkgs/by-name/dr/drbd/package.nix
@@ -119,6 +119,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests.drbd = nixosTests.drbd;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://linbit.com/drbd/";
     description = "Distributed Replicated Block Device, a distributed storage system for Linux (userspace utilities)";
