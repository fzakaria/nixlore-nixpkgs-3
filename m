From: "Luis Pedro Coelho" <luis@luispedro.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] MIN Remove unnecessary shebang patch
Date: Mon, 13 May 2019 05:52:29 +0000
Message-ID: <61430.patch.2801e963801d@nixpkgs.nixlore.dev>
In-Reply-To: <61430@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430/commits/2801e963801d6179746482dbd39231a5598c96c9
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bash patch is automatic
The perl patches become automatic if perl is included in buildInputs

suggested by @markuskowa on GH
---
 pkgs/applications/science/biology/blast/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/science/biology/blast/default.nix b/pkgs/applications/science/biology/blast/default.nix
index a0e01f3b0fe8..afc76fef4314 100644
--- a/pkgs/applications/science/biology/blast/default.nix
+++ b/pkgs/applications/science/biology/blast/default.nix
@@ -77,18 +77,14 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ perl ];
 
-  buildInputs = [ coreutils gawk zlib bzip2 cpio ]
+  # perl is necessary in buildInputs so that installed perl scripts get patched
+  # correctly
+  buildInputs = [ coreutils perl gawk zlib bzip2 cpio ]
     ++ lib.optionals stdenv.isDarwin [ ApplicationServices ];
   hardeningDisable = [ "format" ];
 
   patches = [ ./no_slash_bin.patch ];
 
-  postInstall = ''
-    patchShebangs $out/bin/get_species_taxids.sh
-    patchShebangs $out/bin/legacy_blast.pl
-    patchShebangs $out/bin/update_blastdb.pl
-  '';
-
   enableParallelBuilding = true;
 
   # Many tests require either network access or locally available databases
