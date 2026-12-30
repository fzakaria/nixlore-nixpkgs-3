From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] julia: match upstream JULIA_CPU_TARGET on aarch64-darwin
Date: Wed, 30 Dec 2026 20:43:47 +0000
Message-ID: <609567.patch.2ad9710133af@nixpkgs.nixlore.dev>
In-Reply-To: <609567@nixpkgs.nixlore.dev>
References: <609567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609567/commits/2ad9710133afa50159fb43b6533a165f07ab22f7
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230204347.T1v15L6ct7TQgz6xlKqOnH7bAPpLIWV7OHcB7meC7lA@z>

Upstream JuliaCI/julia-buildkite (utilities/build_envs.sh) builds generic;apple-m1,clone_all on macOS rather than the 6 Linux AArch64 server targets (cortex-a57, thunderx2t99, carmel, neoverse-512tvb). Matching it avoids unnecessary sysimage compilation time and memory usage on aarch64-darwin.

Assisted-by: Antigravity (Gemini Neon)
---
 pkgs/development/compilers/julia/generic.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 2914a1d1c1c9..8db7d8d26211 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -143,7 +143,12 @@ stdenv.mkDerivation (finalAttrs: {
     "OPENBLAS_DYNAMIC_ARCH=1"
   ]
   ++ lib.optionals stdenv.hostPlatform.isAarch64 [
-    "JULIA_CPU_TARGET=generic;cortex-a57;thunderx2t99;carmel,clone_all;apple-m1,base(3);neoverse-512tvb,base(3)"
+    (
+      if stdenv.hostPlatform.isDarwin then
+        "JULIA_CPU_TARGET=generic;apple-m1,clone_all"
+      else
+        "JULIA_CPU_TARGET=generic;cortex-a57;thunderx2t99;carmel,clone_all;apple-m1,base(3);neoverse-512tvb,base(3)"
+    )
   ];
 
   postInstall = ''
