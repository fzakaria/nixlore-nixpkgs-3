From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] skippy-native-runtime: run the packaging script with the default bash
Date: Sat, 12 Dec 2026 08:51:58 +0000
Message-ID: <601200.patch.30d27fd4282c@nixpkgs.nixlore.dev>
In-Reply-To: <601200@nixpkgs.nixlore.dev>
References: <601200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601200/commits/30d27fd4282c6df95f4ac7c6638d7ef506d36d16
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212085158.kTTvlDharZG7crFgeZ6FbrQoDvfBAp6b1ZWvnU2ZK-c@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sk/skippy-native-runtime/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/skippy-native-runtime/package.nix b/pkgs/by-name/sk/skippy-native-runtime/package.nix
index 1d2591179b6e..38630f2e0564 100644
--- a/pkgs/by-name/sk/skippy-native-runtime/package.nix
+++ b/pkgs/by-name/sk/skippy-native-runtime/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   fetchpatch2,
   autoAddDriverRunpath,
-  bashInteractive,
   cmake,
   ninja,
   pkg-config,
@@ -250,9 +249,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       mkdir core && cp -P $out/lib/lib*${effectiveStdenv.hostPlatform.extensions.sharedLibrary}* core/
       patchShebangs skippy/scripts
       # The bundle carries llama.cpp's license, read from the llama.cpp checkout.
-      # The script uses compgen, which the non-interactive bash lacks.
       LLAMA_STAGE_BUILD_DIR=$PWD/core LLAMA_WORKDIR=${finalAttrs.src} \
-        ${lib.getExe bashInteractive} skippy/scripts/package-native-runtime.sh --backend ${backend} \
+        bash skippy/scripts/package-native-runtime.sh --backend ${backend} \
           --keep-runpath --no-model-package-tool --out $out/share/mesh-llm/runtimes \
           --id-suffix nixpkgs
     }
