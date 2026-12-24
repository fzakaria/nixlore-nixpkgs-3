From: "felix" <in@0x23.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpich: fix build on darwin
Date: Thu, 24 Dec 2026 13:00:39 +0000
Message-ID: <606907.patch.35d5de4acd46@nixpkgs.nixlore.dev>
In-Reply-To: <606907@nixpkgs.nixlore.dev>
References: <606907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606907/commits/35d5de4acd467ec25ea98f02738dc98948a6ac00
X-GitHub-Login: soupdiver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/development/libraries/mpich/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
index 57d6d83ecb1f..c25044d11b93 100644
--- a/pkgs/development/libraries/mpich/default.nix
+++ b/pkgs/development/libraries/mpich/default.nix
@@ -40,6 +40,10 @@ let
   ];
 
   libExt = stdenv.hostPlatform.extensions.sharedLibrary;
+
+  # Libraries that embed the configure line. Linux only has libmpi.so.12;
+  # Darwin has libmpi.12.dylib and a separate libpmpi.12.dylib.
+  libmpiPattern = if stdenv.hostPlatform.isDarwin then "lib*mpi.*${libExt}" else "libmpi${libExt}*";
 in
 
 assert (ch4backend.pname == "ucx" || ch4backend.pname == "libfabric");
@@ -144,7 +148,7 @@ stdenv.mkDerivation rec {
       -t "''${!outputDev}" \
       -t "''${!outputDoc}" \
       -t "''${!outputMan}" \
-      $(find "$out"/lib -type f -name 'libmpi${libExt}*')
+      $(find "$out"/lib -type f -name '${libmpiPattern}')
     remove-references-to \
       -t "''${!outputDev}" \
       -t "''${!outputDoc}" \
