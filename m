From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] julia: bound test worker count and RSS in testsuite
Date: Wed, 30 Dec 2026 20:43:46 +0000
Message-ID: <609567.patch.4c1b9b9f3076@nixpkgs.nixlore.dev>
In-Reply-To: <609567@nixpkgs.nixlore.dev>
References: <609567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609567/commits/4c1b9b9f30769d1fea913314205cd1f4f8502403
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230204346.RotiqdLE0JVJ3OnYd98gqr__X_Z3vOBYKMCVAY_aMY4@z>

Respect NIX_BUILD_CORES via JULIA_CPU_THREADS so runtests.jl does not
spawn more workers than allocated build cores, and set
JULIA_TEST_MAXRSS_MB=2048 so test workers recycle instead of growing
unboundedly and OOM-thrashing 16 GiB machines.

Assisted-by: Antigravity (Gemini Neon)
---
 pkgs/development/compilers/julia/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 6206908f335b..2914a1d1c1c9 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -192,6 +192,10 @@ stdenv.mkDerivation (finalAttrs: {
         }
         ''
           export JULIA_TEST_USE_MULTIPLE_WORKERS="true"
+          if [ -n "''${NIX_BUILD_CORES:-}" ] && [ "$NIX_BUILD_CORES" -gt 0 ]; then
+            export JULIA_CPU_THREADS="$NIX_BUILD_CORES"
+          fi
+          export JULIA_TEST_MAXRSS_MB=2048
           # Some tests require read/write access to $HOME.
           # And $HOME cannot be equal to $TMPDIR as it causes test failures
           export HOME=$(mktemp -d)
