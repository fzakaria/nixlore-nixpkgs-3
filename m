From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] extract_url: move src to more conventional place
Date: Sat, 25 Aug 2018 13:27:52 +0000
Message-ID: <45624.patch.225f027c5699@nixpkgs.nixlore.dev>
In-Reply-To: <45624@nixpkgs.nixlore.dev>
References: <45624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45624/commits/225f027c5699ab9681ea85ae120dfa5ba09d6f64
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/extract_url/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/extract_url/default.nix b/pkgs/applications/misc/extract_url/default.nix
index b079eff111ff..95e8ac3a291c 100644
--- a/pkgs/applications/misc/extract_url/default.nix
+++ b/pkgs/applications/misc/extract_url/default.nix
@@ -14,6 +14,13 @@ in stdenv.mkDerivation rec {
   name = "extract_url-${version}";
   version = "1.6.2";
 
+  src = fetchFromGitHub {
+    owner = "m3m0ryh0l3";
+    repo = "extracturl";
+    rev = "v${version}";
+    sha256 = "05589lp15jmcpbj4y9a3hmf6n2gsqrm4ybcyh3hd4j6pc7hmnhny";
+  };
+
   nativeBuildInputs = [ PodChecker makeWrapper ];
   propagatedBuildInputs = [ perl ] ++ perlDeps;
 
@@ -28,13 +35,6 @@ in stdenv.mkDerivation rec {
       --set PERL5LIB "${lib.makeFullPerlPath perlDeps}"
   '';
 
-  src = fetchFromGitHub {
-    owner = "m3m0ryh0l3";
-    repo = "extracturl";
-    rev = "v${version}";
-    sha256 = "05589lp15jmcpbj4y9a3hmf6n2gsqrm4ybcyh3hd4j6pc7hmnhny";
-  };
-
   meta = with lib; {
     homepage = "https://www.memoryhole.net/~kyle/extract_url/";
     description = "Extracts URLs from MIME messages or plain text";
