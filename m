From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] mimic
Date: Sat, 03 Mar 2018 14:20:10 +0000
Message-ID: <36248.patch.9ddf57159893@nixpkgs.nixlore.dev>
In-Reply-To: <36248@nixpkgs.nixlore.dev>
References: <36248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36248/commits/9ddf57159893956b61ec1f3e4009ed8be3e2a23d
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mycroft/mimic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mycroft/mimic.nix b/pkgs/servers/mycroft/mimic.nix
index 0248a043c297..22405e687a77 100644
--- a/pkgs/servers/mycroft/mimic.nix
+++ b/pkgs/servers/mycroft/mimic.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, autoreconfHook, pkgconfig
-, alsaLib, icu }:
+, alsaLib, icu, libpulseaudio, pcre, portaudio }:
 
 stdenv.mkDerivation rec {
   name = "mycroft-mimic-${version}";
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     sha256 = "1wkpbwk88lsahzkc7pzbznmyy0lc02vsp0vkj8f1ags1gh0lc52j";
   };
 
-  buildInputs = [ alsaLib icu ];
+  buildInputs = [ alsaLib icu pcre portaudio ] ++ stdenv.lib.optional stdenv.isLinux libpulseaudio;
 
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
 
