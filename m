From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpsbabel: enable parallel building
Date: Mon, 16 Nov 2015 21:26:46 +0000
Message-ID: <11071.patch.efdc9a0bd809@nixpkgs.nixlore.dev>
In-Reply-To: <11071@nixpkgs.nixlore.dev>
References: <11071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11071/commits/efdc9a0bd809dfe502934d8e8f40f2355b165fc7
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gpsbabel/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/gpsbabel/default.nix b/pkgs/applications/misc/gpsbabel/default.nix
index 42c6854b4446..90de624c733f 100644
--- a/pkgs/applications/misc/gpsbabel/default.nix
+++ b/pkgs/applications/misc/gpsbabel/default.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
     # extended precision fixes this problem.
     ++ stdenv.lib.optional stdenv.isi686 "CXXFLAGS=-ffloat-store";
 
+  enableParallelBuilding = true;
+
   doCheck = true;
   preCheck = ''
     patchShebangs testo
