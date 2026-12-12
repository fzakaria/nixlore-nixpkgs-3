From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] buildMozillaMach: only use full LTO on x86_64-linux
Date: Sat, 12 Dec 2026 15:20:42 +0000
Message-ID: <601400.patch.6125e1866431@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/6125e18664317705eee79ba1aa8e9dd4e1ff9a61
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152042.kLJou1ArD7WVM01VMlvGpHHjoAT9mcD9FBgyLCBSTzw@z>

This follows upstream defaults and could reduce the bottlenecks we see on
aarch64-linux infrastructure.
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
