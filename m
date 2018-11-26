From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valgrind: Disable parallel building
Date: Mon, 26 Nov 2018 21:04:54 +0000
Message-ID: <51082.patch.7856501be684@nixpkgs.nixlore.dev>
In-Reply-To: <51082@nixpkgs.nixlore.dev>
References: <51082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51082/commits/7856501be6840a7dde7ca8c542178e542eb12c1f
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/valgrind/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/valgrind/default.nix b/pkgs/development/tools/analysis/valgrind/default.nix
index a371bc2e0022..2fcbf5eb5f41 100644
--- a/pkgs/development/tools/analysis/valgrind/default.nix
+++ b/pkgs/development/tools/analysis/valgrind/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   # GDB is needed to provide a sane default for `--db-command'.
   buildInputs = [ perl gdb ]  ++ stdenv.lib.optionals (stdenv.isDarwin) [ bootstrap_cmds xnu ];
 
-  enableParallelBuilding = true;
+  enableParallelBuilding = false;
   separateDebugInfo = stdenv.isLinux;
 
   preConfigure = stdenv.lib.optionalString stdenv.isDarwin (
