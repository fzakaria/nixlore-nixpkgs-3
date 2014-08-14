From: "Gergely Risko" <errge@nilcons.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Merge 3 runtime zlibs to 1
Date: Thu, 14 Aug 2014 15:38:04 +0000
Message-ID: <3591.patch.dece4cbcb04e@nixpkgs.nixlore.dev>
In-Reply-To: <3591@nixpkgs.nixlore.dev>
References: <3591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3591/commits/dece4cbcb04ea5fb075bd31f981b90fb51f59f9c
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were 3 zlibs lying around in case of linux:
  - 1 used by gcc (for JAR handling in the Java frontend),
  - 1 used by stdenv other tools (e.g. binutils),
  - 1 for the rest of the system.

This was because of some knot-tying issues in the stage/round logic in
the linux specific pure stdenv builder.
---
 pkgs/stdenv/linux/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 2bedddbf2708..cf0a43fd20f6 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -218,7 +218,7 @@ rec {
     };
     extraPath = [ stage3.pkgs.xz ];
     overrides = pkgs: {
-      inherit (stage3.pkgs) gettext gnum4 gmp perl glibc;
+      inherit (stage3.pkgs) gettext gnum4 gmp perl glibc zlib;
     };
   };
 
@@ -267,7 +267,7 @@ rec {
       inherit gcc;
       inherit (stage4.pkgs)
         gzip bzip2 xz bash binutils coreutils diffutils findutils gawk
-        glibc gnumake gnused gnutar gnugrep gnupatch patchelf
+        glibc zlib gnumake gnused gnutar gnugrep gnupatch patchelf
         attr acl paxctl;
     };
   };
