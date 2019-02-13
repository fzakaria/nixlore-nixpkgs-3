From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keybase: on Linux, symlink kbfsfuse, git-remote-keybase into main package
Date: Wed, 13 Feb 2019 05:04:40 +0000
Message-ID: <55679.patch.3a42a7b6ae39@nixpkgs.nixlore.dev>
In-Reply-To: <55679@nixpkgs.nixlore.dev>
References: <55679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55679/commits/3a42a7b6ae39164901586493587bf95e4f4a5ae6
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes some innocuous errors when keybase tries to detect the
version kbfs, which it does by default now to warn of upgrade
compatibility.  Furthermore including git-remote-keybase seems rather
sensible, considering I (at least) expected the 'keybase' application to
simply include these things

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/tools/security/keybase/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
index 36b7709c56a8..15fae09929b9 100644
--- a/pkgs/tools/security/keybase/default.nix
+++ b/pkgs/tools/security/keybase/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, buildGoPackage, fetchurl, cf-private
 , AVFoundation, AudioToolbox, ImageIO, CoreMedia
-, Foundation, CoreGraphics, MediaToolbox
+, Foundation, CoreGraphics, MediaToolbox, kbfs
 }:
 
 buildGoPackage rec {
@@ -24,6 +24,11 @@ buildGoPackage rec {
   ];
   buildFlags = [ "-tags production" ];
 
+  postInstall = lib.optionalString stdenv.isLinux ''
+    ln -s ${kbfs}/bin/kbfsfuse           $bin/bin/kbfsfuse
+    ln -s ${kbfs}/bin/git-remote-keybase $bin/bin/git-remote-keybase
+  '';
+
   meta = with stdenv.lib; {
     homepage = https://www.keybase.io/;
     description = "The Keybase official command-line utility and service.";
