From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] bam: python -> python2
Date: Sat, 11 Jan 2020 23:13:07 +0000
Message-ID: <77535.patch.7bbe0320b85b@nixpkgs.nixlore.dev>
In-Reply-To: <77535@nixpkgs.nixlore.dev>
References: <77535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77535/commits/7bbe0320b85b66ca86abba935ab6252c7754c28e
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bam/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bam/default.nix b/pkgs/development/tools/build-managers/bam/default.nix
index 969cd9879746..962a124112e2 100644
--- a/pkgs/development/tools/build-managers/bam/default.nix
+++ b/pkgs/development/tools/build-managers/bam/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, lua5_3, python }:
+{ stdenv, fetchFromGitHub, lua5_3, python2 }:
 
 stdenv.mkDerivation rec {
   pname = "bam";
@@ -11,11 +11,11 @@ stdenv.mkDerivation rec {
     sha256 = "13br735ig7lygvzyfd15fc2rdygrqm503j6xj5xkrl1r7w2wipq6";
   };
 
-  buildInputs = [ lua5_3 python ];
+  buildInputs = [ lua5_3 python2 ];
 
   buildPhase = ''${stdenv.shell} make_unix.sh'';
 
-  checkPhase = ''${python.interpreter} scripts/test.py'';
+  checkPhase = ''${python2.interpreter} scripts/test.py'';
 
   installPhase = ''
     mkdir -p "$out/share/bam"
