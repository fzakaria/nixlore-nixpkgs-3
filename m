From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nauty: add option to build thread-safe libraries
Date: Wed, 09 Dec 2026 13:52:03 +0000
Message-ID: <599838.patch.1991259e91f0@nixpkgs.nixlore.dev>
In-Reply-To: <599838@nixpkgs.nixlore.dev>
References: <599838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599838/commits/1991259e91f0a36d7b8ae0afabe296ef82cc4f01
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables building the libnautyT* library variants.
---
 pkgs/by-name/na/nauty/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/na/nauty/package.nix b/pkgs/by-name/na/nauty/package.nix
index 1b0620311b22..1a62adfc04a2 100644
--- a/pkgs/by-name/na/nauty/package.nix
+++ b/pkgs/by-name/na/nauty/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  enableThreadsafe ? false,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nauty";
@@ -31,6 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  buildFlags = lib.optionals enableThreadsafe [ "TLSlibs" ];
+
+  installFlags = lib.optionals enableThreadsafe [ "TLSinstall" ];
+
   postInstall = ''
     mkdir -p "$out/share/doc/nauty" "$dev/include/nauty"
     cp [Rr][Ee][Aa][Dd]* COPYRIGHT This* [Cc]hange* "$out/share/doc/nauty"
