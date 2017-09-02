From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] weechat: make home directory configurable
Date: Sat, 02 Sep 2017 16:26:21 +0000
Message-ID: <28897.patch.a0f0e2d0067d@nixpkgs.nixlore.dev>
In-Reply-To: <28897@nixpkgs.nixlore.dev>
References: <28897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28897/commits/a0f0e2d0067d04d1d00b082ed6e2d4827214e300
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/weechat/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index 49cbe29eaf22..247364d12663 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -8,6 +8,7 @@
 , pythonPackages
 , rubySupport ? true, ruby
 , tclSupport ? true, tcl
+, homeDir ? null, lib
 , extraBuildInputs ? [] }:
 
 assert guileSupport -> guile != null;
@@ -62,13 +63,15 @@ stdenv.mkDerivation rec {
     # Fix '_res_9_init: undefined symbol' error
     + (stdenv.lib.optionalString stdenv.isDarwin "-DBIND_8_COMPAT=1 -lresolv");
 
-  postInstall = with stdenv.lib; ''
+  postInstall = let
+    homeDirOption = lib.optionalString (homeDir != null) "--add-flags '-d ${homeDir}'";
+  in with stdenv.lib; ''
     NIX_PYTHONPATH="$out/lib/${python.libPrefix}/site-packages"
     wrapProgram "$out/bin/weechat" \
       ${optionalString perlSupport "--prefix PATH : ${perl}/bin"} \
       --prefix PATH : ${pythonPackages.python}/bin \
       --prefix PYTHONPATH : "$PYTHONPATH" \
-      --prefix PYTHONPATH : "$NIX_PYTHONPATH"
+      --prefix PYTHONPATH : "$NIX_PYTHONPATH" ${homeDirOption}
   '';
 
   meta = {
