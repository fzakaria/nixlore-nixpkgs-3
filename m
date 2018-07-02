From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] idris: Wrap with IDRIS_CC
Date: Mon, 02 Jul 2018 02:20:36 +0000
Message-ID: <42855.patch.b6cfa372f09b@nixpkgs.nixlore.dev>
In-Reply-To: <42855@nixpkgs.nixlore.dev>
References: <42855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42855/commits/b6cfa372f09b908866878df006e2a65c5a865280
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously idris used the C compiler from PATH for the C backend, which
means that the results and whether it even succeeds can vary between
systems (e.g. if a Nix-built Idris was used on a super old Linux system,
the cc installed there might not even work for Idris' C).

To make this more predictable, this commit sets the IDRIS_CC env var,
which Idris will prefer over searching in PATH, to a Nix-provided gcc
executable, given that it is not already set, so it's still possible to
override.
---
 pkgs/development/idris-modules/idris-wrapper.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/idris-modules/idris-wrapper.nix b/pkgs/development/idris-modules/idris-wrapper.nix
index fcd02c4da246..5699f8b61b6f 100644
--- a/pkgs/development/idris-modules/idris-wrapper.nix
+++ b/pkgs/development/idris-modules/idris-wrapper.nix
@@ -1,4 +1,4 @@
-{ symlinkJoin, makeWrapper, stdenv }: idris: { path, lib }:
+{ symlinkJoin, makeWrapper, stdenv, gcc }: idris: { path, lib }:
 
 symlinkJoin {
   name = idris.name;
@@ -8,6 +8,7 @@ symlinkJoin {
   meta.platforms = idris.meta.platforms;
   postBuild = ''
     wrapProgram $out/bin/idris \
+      --run 'export IDRIS_CC=''${IDRIS_CC:-${stdenv.lib.getBin gcc}/bin/gcc}' \
       --suffix PATH : ${ stdenv.lib.makeBinPath path } \
       --suffix LIBRARY_PATH : ${stdenv.lib.makeLibraryPath lib}
       '';
