From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valgrind: disable parallel building on Darwin
Date: Mon, 26 Nov 2018 17:05:34 +0000
Message-ID: <51066.patch.bc6f3cd27cab@nixpkgs.nixlore.dev>
In-Reply-To: <51066@nixpkgs.nixlore.dev>
References: <51066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51066/commits/bc6f3cd27cab7b5879ddaf318908a53dd5711769
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing an unrelated stdenv change, I was having trouble
rebuilding this package on Darwin. It seems to be some sort of race
where it tries to run `ar` on an object file that hasn't been built
yet. I haven't had any problem building it (multiple times) since I
disabled parallel building, so that seems to be the fix.
---
 pkgs/development/tools/analysis/valgrind/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/valgrind/default.nix b/pkgs/development/tools/analysis/valgrind/default.nix
index a371bc2e0022..005596ba9632 100644
--- a/pkgs/development/tools/analysis/valgrind/default.nix
+++ b/pkgs/development/tools/analysis/valgrind/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   # GDB is needed to provide a sane default for `--db-command'.
   buildInputs = [ perl gdb ]  ++ stdenv.lib.optionals (stdenv.isDarwin) [ bootstrap_cmds xnu ];
 
-  enableParallelBuilding = true;
+  enableParallelBuilding = !stdenv.isDarwin;
   separateDebugInfo = stdenv.isLinux;
 
   preConfigure = stdenv.lib.optionalString stdenv.isDarwin (
