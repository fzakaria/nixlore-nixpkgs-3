From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] libretro.dosbox-pure: fix build on darwin
Date: Sun, 27 Dec 2026 23:44:42 +0000
Message-ID: <608274.patch.c7e837e6fffd@nixpkgs.nixlore.dev>
In-Reply-To: <608274@nixpkgs.nixlore.dev>
References: <608274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608274/commits/c7e837e6fffd7b856c8877dbcefe641142204272
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix b/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
index 8baa199f6c8e..9e66fd8b0b5e 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromCodeberg,
   mkLibretroCore,
 }:
@@ -16,6 +17,8 @@ mkLibretroCore {
 
   hardeningDisable = [ "format" ];
   makefile = "Makefile";
+  # Detected by looking for /Applications, which the sandbox hides
+  makeFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "ISMAC=1" ];
 
   meta = {
     description = "Port of DOSBox to libretro aiming for simplicity and ease of use";
