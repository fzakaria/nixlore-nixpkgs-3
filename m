From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] bazarr: use unrar instead of unar
Date: Sat, 12 Dec 2026 15:20:08 +0000
Message-ID: <601400.patch.bac54e179d3b@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/bac54e179d3b669822375d0228378a987b7e74c3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152008.LrNBNWglIp1vy614RCCMLzzcWoMg143G3KKOlf19Djk@z>

This is an INTERESTING one.

bazarr uses the rarfile module, which supports a bunch of backends:
- unrar, which is unfree
- 7zz_/p7zip, which is also unfree if built with unrar support
- libarchive bsdtar, which is free but limited
- unar, aka The Unarchiver, aka That macOS Thing, which is limited in OTHER ways,
  and also requires an objc toolchain to build, which is often broken/outdated in nixpkgs

Historically, nixpkgs has shipped unar here, but the objc/gnustep stuff is a mess,
so we want to do _not that_. Ideally we'd just ship libarchive and be done with it,
but bazarr explicitly overrides which backends it's looking for, for whatever reason:

- https://github.com/morpheus65535/bazarr/blob/5406d98d5efa630f7f491216133d81905a819431/bazarr/init.py#L187
- https://github.com/morpheus65535/bazarr/blob/5406d98d5efa630f7f491216133d81905a819431/custom_libs/subzero/lib/rar.py#L11

Which means the only things that will actually work as intended here are
either unrar shaped or unar shaped, and as established we don't want to
be anywhere near unar.

So, give it unrar-free, which is a wrapper on top of libarchive that
exposes an unrar-shaped interface, and let users opt into the real unrar
should they find themselves in a situation where they actually need it.
---
 pkgs/by-name/ba/bazarr/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bazarr/package.nix b/pkgs/by-name/ba/bazarr/package.nix
index 7c12627a059d..32a04f5b5fb7 100644
--- a/pkgs/by-name/ba/bazarr/package.nix
+++ b/pkgs/by-name/ba/bazarr/package.nix
@@ -9,8 +9,13 @@
   nixosTests,
   nodejs_24,
   python3Packages,
-  unar,
+  unrar,
+  unrar-free,
+  enableUnfree ? false,
 }:
+let
+  unrar' = if enableUnfree then unrar else unrar-free;
+in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "bazarr";
   version = "1.6.3";
@@ -58,7 +63,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --prefix PATH : ${
         lib.makeBinPath [
           ffmpeg
-          unar
+          unrar'
         ]
       } \
       --prefix PYTHONPATH : ${python3Packages.makePythonPath finalAttrs.passthru.dependencies} \
