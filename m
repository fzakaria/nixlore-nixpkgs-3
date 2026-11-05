From: "Achim Schneider" <achim.schneider@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] tetragon: build with -trimpath to drop runtime reference to go
Date: Thu, 05 Nov 2026 21:31:58 +0000
Message-ID: <583792.patch.5515e205d689@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/5515e205d689421e64bf3f875bc15a6423f0f6e3
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without -trimpath the GOROOT store path is embedded in bin/tetragon and
bin/tetra, which pulls the whole Go toolchain (~257 MiB) into the runtime
closure. Go is not needed at runtime; the BPF objects are shipped prebuilt.

Closure size on x86_64-linux: 506.5 MiB -> 251.8 MiB.
disallowedReferences guards against the reference coming back.

Fixes #562854

Assisted-by: Claude Code (Claude Fable 5.1)
Co-Authored-By: Claude Fable 5.1 <noreply@anthropic.com>
---
 pkgs/by-name/te/tetragon/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/te/tetragon/package.nix b/pkgs/by-name/te/tetragon/package.nix
index d263e6d490fc..1067662ac7c6 100644
--- a/pkgs/by-name/te/tetragon/package.nix
+++ b/pkgs/by-name/te/tetragon/package.nix
@@ -47,8 +47,13 @@ stdenv.mkDerivation (finalAttrs: {
     LOCAL_CLANG = 1;
     LOCAL_CLANG_FORMAT = 1;
     NIX_CFLAGS_COMPILE = "-fno-stack-protector -Qunused-arguments -Wno-default-const-init-var-unsafe";
+    # Without -trimpath the GOROOT store path ends up in the binaries and
+    # pulls the whole Go toolchain into the runtime closure.
+    GOFLAGS = "-trimpath";
   };
 
+  disallowedReferences = [ go ];
+
   buildPhase = ''
     runHook preBuild
 
