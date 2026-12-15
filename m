From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zram-generator: Use bashNonInteractive
Date: Tue, 15 Dec 2026 12:04:41 +0000
Message-ID: <602744.patch.9d3a4d818b8b@nixpkgs.nixlore.dev>
In-Reply-To: <602744@nixpkgs.nixlore.dev>
References: <602744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602744/commits/9d3a4d818b8b1ab5cce221a572facecbdcdcc87b
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given bash is being used for some kind of non interactive execution, use
the correct one.
---
 pkgs/by-name/zr/zram-generator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zr/zram-generator/package.nix b/pkgs/by-name/zr/zram-generator/package.nix
index 2d51cf30e7e2..935b5b73fbf1 100644
--- a/pkgs/by-name/zr/zram-generator/package.nix
+++ b/pkgs/by-name/zr/zram-generator/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
-  bash,
+  bashNonInteractive,
   ronn,
   systemdLibs,
   kmod,
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace src/generator.rs \
       --replace-fail 'Command::new("modprobe")' 'Command::new("${kmod}/bin/modprobe")'
     substituteInPlace src/config.rs \
-      --replace-fail 'Command::new("/bin/sh")' 'Command::new("${bash}/bin/sh")'
+      --replace-fail 'Command::new("/bin/sh")' 'Command::new("${bashNonInteractive}/bin/sh")'
   '';
 
   nativeBuildInputs = [
