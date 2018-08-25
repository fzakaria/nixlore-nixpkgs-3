From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] extract_url: fix make flags style
Date: Sat, 25 Aug 2018 13:27:56 +0000
Message-ID: <45624.patch.9bac9f1529de@nixpkgs.nixlore.dev>
In-Reply-To: <45624@nixpkgs.nixlore.dev>
References: <45624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45624/commits/9bac9f1529de4505f0ee68839a3cc79be6fc9312
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/extract_url/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/extract_url/default.nix b/pkgs/applications/misc/extract_url/default.nix
index 2ef1ca70a6a1..c401b1dccd90 100644
--- a/pkgs/applications/misc/extract_url/default.nix
+++ b/pkgs/applications/misc/extract_url/default.nix
@@ -24,8 +24,8 @@ in stdenv.mkDerivation rec {
   nativeBuildInputs = [ PodChecker makeWrapper ];
   buildInputs = [ perl ] ++ perlDeps;
 
-  makeFlags = "prefix=$(out)";
-  installFlags = "INSTALL=install";
+  makeFlags = [ "prefix=$(out)" ];
+  installFlags = [ "INSTALL=install" ];
 
   postFixup = ''
     wrapProgram "$out/bin/extract_url" \
