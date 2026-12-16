From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildMozillaMach: only use full LTO on x86_64-linux
Date: Wed, 16 Dec 2026 17:09:46 +0000
Message-ID: <603279.patch.762bc3a6bc95@nixpkgs.nixlore.dev>
In-Reply-To: <603279@nixpkgs.nixlore.dev>
References: <603279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603279/commits/762bc3a6bc9583f1f33df6884adec94b54ec4557
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This follows upstream defaults and could reduce the bottlenecks we see on
aarch64-linux infrastructure.

(cherry picked from commit 6125e18664317705eee79ba1aa8e9dd4e1ff9a61)
---
 pkgs/build-support/build-mozilla-mach/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 4a65592a600c..33ee9c638487 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -488,7 +488,8 @@ buildStdenv.mkDerivation {
   ]
   # LTO is done using clang and lld.
   ++ lib.optionals enableLTO [
-    "--enable-lto=cross,full" # Cross-Language LTO
+    # compare lto() in build/moz.configure/lto-pgo.configure
+    "--enable-lto=cross,${if stdenv.hostPlatform.isx86_64 then "full" else "thin"}" # Cross-Language LTO
     "--enable-linker=lld"
   ]
   ++ lib.optional (isElfhackPlatform stdenv) (enableFeature enableElfhack "elf-hack")
