From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythia: fix the run path its plugins are found on
Date: Thu, 17 Dec 2026 15:26:38 +0000
Message-ID: <603815.patch.792ffd5a82c1@nixpkgs.nixlore.dev>
In-Reply-To: <603815@nixpkgs.nixlore.dev>
References: <603815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603815/commits/792ffd5a82c137f0ae58e2c271200ba85638dbfe
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pythia opens its plugins by file name alone: libpythia8lhapdf6.so, once
a PDF set of LHAPDF is asked for ("PDF:pSet = LHAPDF6:..."). They are
then looked up on the run path of libpythia8, which Pythia's Makefile
sets to "../lib:$(PREFIX_LIB)".

On Linux, the fixup phase shrinks that to the directories of the
libraries libpythia8 links. Its own directory is not one of them, so
what was left was "../lib", relative to the working directory, and a
program linked against Pythia stopped in its initialisation, unless
LD_LIBRARY_PATH named Pythia's lib directory:

  PYTHIA Error in dlopen_plugin: libpythia8lhapdf6.so: cannot open
  shared object file: No such file or directory
  PYTHIA Error in BeamSetup::initPDFs: could not set up PDF for beam A
  PYTHIA Abort from BeamSetup::initBeams: PDF initialization failed

On Darwin, the two directories with the colon between them are one run
path entry, of a directory that does not exist.

Make the run path the library's own directory: in the Makefile, and on
ELF once more after the fixup.

Assisted-by: Claude Fable 5.2
---
 pkgs/by-name/py/pythia/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/py/pythia/package.nix b/pkgs/by-name/py/pythia/package.nix
index edaf9e4c61e0..60adcd900a66 100644
--- a/pkgs/by-name/py/pythia/package.nix
+++ b/pkgs/by-name/py/pythia/package.nix
@@ -57,6 +57,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  # Pythia opens its plugins by file name alone, e.g. libpythia8lhapdf6.so
+  # for the PDF sets of LHAPDF, so they are looked up on the run path of
+  # libpythia8. The Makefile makes that "../lib:$(PREFIX_LIB)", which Mach-O
+  # reads as one directory, and one that does not exist.
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail '-Wl,-rpath,../lib:$(PREFIX_LIB)' '-Wl,-rpath,$(PREFIX_LIB)'
+  '';
+
+  # On ELF, the fixup phase has shrunk the run path to the directories of the
+  # libraries libpythia8 links, and its own directory is not one of them.
+  postFixup = lib.optionalString stdenv.hostPlatform.isElf ''
+    patchelf --add-rpath "$out/lib" "$out/lib/libpythia8.so"
+  '';
+
   meta = {
     description = "Program for the generation of high-energy physics events";
     mainProgram = "pythia8-config";
