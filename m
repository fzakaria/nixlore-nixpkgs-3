From: "hhm" <heehooman+vcs-ci@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cuetools: symlink cuetag to cuetag.sh
Date: Tue, 26 Feb 2019 05:07:52 +0000
Message-ID: <56397.patch.99d338b130da@nixpkgs.nixlore.dev>
In-Reply-To: <56397@nixpkgs.nixlore.dev>
References: <56397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56397/commits/99d338b130dac78984b9bf2061f6ad346cf9b44e
X-GitHub-Login: hhm0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian-based distros call cuetag.sh "cuetag" (see https://packages.debian.org/buster/amd64/cuetools/filelist).
This adds a symlink for compatibility with those distros.
---
 pkgs/tools/cd-dvd/cuetools/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/cd-dvd/cuetools/default.nix b/pkgs/tools/cd-dvd/cuetools/default.nix
index d600f2804004..2911f61e249d 100644
--- a/pkgs/tools/cd-dvd/cuetools/default.nix
+++ b/pkgs/tools/cd-dvd/cuetools/default.nix
@@ -15,6 +15,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ bison flac flex id3v2 vorbis-tools ];
 
+  postInstall = ''
+    # add link for compatibility with Debian-based distros, which package `cuetag.sh` as `cuetag`
+    ln -s $out/bin/cuetag.sh $out/bin/cuetag
+  '';
+
   meta = with stdenv.lib; {
     description = "A set of utilities for working with cue files and toc files";
     homepage = https://github.com/svend/cuetools;
