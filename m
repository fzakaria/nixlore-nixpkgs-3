From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix binutils build on osx
Date: Thu, 24 Jul 2014 17:26:55 +0000
Message-ID: <3362.patch.54a8bbb105d7@nixpkgs.nixlore.dev>
In-Reply-To: <3362@nixpkgs.nixlore.dev>
References: <3362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3362/commits/54a8bbb105d76e286710060587c01eca9643b003
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/binutils/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 3caeee7287a1..e8a5b5c5e45e 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -55,7 +55,9 @@ stdenv.mkDerivation rec {
 
   # As binutils takes part in the stdenv building, we don't want references
   # to the bootstrap-tools libgcc (as uses to happen on arm/mips)
-  NIX_CFLAGS_COMPILE = "-static-libgcc";
+  NIX_CFLAGS_COMPILE = "-static-libgcc" +
+    # sbrk is deprecated in OSX >= 10.9
+    stdenv.lib.optionalString stdenv.isDarwin " -Wno-error=deprecated-declarations";
 
   configureFlags =
     [ "--enable-shared" "--enable-deterministic-archives" ]
