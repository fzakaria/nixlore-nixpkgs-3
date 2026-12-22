From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fdupes: set MANPATH for "help" command
Date: Tue, 22 Dec 2026 22:40:55 +0000
Message-ID: <606182.patch.8effb85ef74f@nixpkgs.nixlore.dev>
In-Reply-To: <606182@nixpkgs.nixlore.dev>
References: <606182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606182/commits/8effb85ef74f3263a5763eef1f594fb1e7a19fcb
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the "help" command in fdupes runs a `man` command under the
covers.  That only works if it can find the manual page, which requires
either fdupes to be on PATH (so the manpath(5) path searching can find
the manuals) or MANPATH to be set to an appropriate directory.

Add a wrapper around fdupes that sets the MANPATH environment variable
such that the "help" command works even if fdupes is being run by
specifying the full /nix/store/.../bin/fdupes path or by using a command
like `nix run nixpkgs#fdupes`.
---
 pkgs/by-name/fd/fdupes/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/fd/fdupes/package.nix b/pkgs/by-name/fd/fdupes/package.nix
index 1670297ca335..c9827ec66fd0 100644
--- a/pkgs/by-name/fd/fdupes/package.nix
+++ b/pkgs/by-name/fd/fdupes/package.nix
@@ -7,6 +7,7 @@
   ncurses,
   pcre2,
   sqlite,
+  makeBinaryWrapper,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,6 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    makeBinaryWrapper
   ];
   buildInputs = [
     ncurses
@@ -30,6 +32,17 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
   ];
 
+  # Make sure that the "help" command in interactive mode can find the manual
+  # page.  This isn't necessary if fdupes can be found in `PATH`, as manpath(5)
+  # means the path to the man page will be found automatically, but it is
+  # required if it's run by specifying the full path to the executable or using
+  # `nix run` or similar.
+  postFixup = ''
+    wrapProgram "$out"/bin/fdupes \
+        --inherit-argv0 \
+        --prefix MANPATH : "$out"/share/man
+  '';
+
   meta = {
     description = "Identifies duplicate files residing within specified directories";
     longDescription = ''
