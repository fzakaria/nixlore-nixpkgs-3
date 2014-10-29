From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Better work-around for stumpwmContrib dependency
Date: Wed, 29 Oct 2014 00:37:35 +0000
Message-ID: <4710.patch.cb5ed5626ad2@nixpkgs.nixlore.dev>
In-Reply-To: <4710@nixpkgs.nixlore.dev>
References: <4710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4710/commits/cb5ed5626ad2120c7bcddd23d27e468350f0075e
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/stumpwm/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/stumpwm/default.nix b/pkgs/applications/window-managers/stumpwm/default.nix
index 57f254b26b47..03c24ff545ef 100644
--- a/pkgs/applications/window-managers/stumpwm/default.nix
+++ b/pkgs/applications/window-managers/stumpwm/default.nix
@@ -29,10 +29,11 @@ stdenv.mkDerivation rec {
  installPhase = ''
    make
    make install
-   # STUMPWM_CONTRIB_DIR is not actually used. We just set it so that
-   # stumpwmContrib gets retained as a runtime dependency because for
-   # some reason $out/bin/stumpwm does not contain a reference to it.
-   wrapProgram $out/bin/stumpwm --set STUMPWM_CONTRIB_DIR "${stumpwmContrib}/contrib"
+   # For some reason, stumpwmContrib is not retained as a runtime
+   # dependency (probably because $out/bin/stumpwm is compressed or
+   # obfuscated in some way). Thus we add an explicit reference here.
+   mkdir $out/nix-support
+   echo ${stumpwmContrib} > $out/nix-support/stumpwm-contrib
  '';
 
   meta = with stdenv.lib; {
