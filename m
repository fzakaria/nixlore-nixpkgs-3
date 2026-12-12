From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] docker-sbx: add llmman support to Linux builds
Date: Sat, 12 Dec 2026 12:47:09 +0000
Message-ID: <601324.patch.5d1c89ffaf5e@nixpkgs.nixlore.dev>
In-Reply-To: <601324@nixpkgs.nixlore.dev>
References: <601324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601324/commits/5d1c89ffaf5e26f9908ada8bd41882ce25322954
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-darwin tarball includes the llmman binary, but the linux
tarballs do not. Symlink the nixpkgs llmman binary to get sbx to
recognize it.
---
 pkgs/by-name/do/docker-sbx/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
index 48fc42752894..9c7f8a07636d 100644
--- a/pkgs/by-name/do/docker-sbx/package.nix
+++ b/pkgs/by-name/do/docker-sbx/package.nix
@@ -11,6 +11,7 @@
   xxhash,
   zlib,
   zstd,
+  llmman,
   versionCheckHook,
 }:
 let
@@ -79,6 +80,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         wrapProgram $out/bin/sbx \
           --prefix PATH : ${lib.makeBinPath [ e2fsprogs ]}
 
+        ln -s ${lib.getExe llmman} $out/bin/llmman
+
         ${lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
           export HOME=$TMPDIR
           $out/bin/sbx completion bash > sbx.bash
