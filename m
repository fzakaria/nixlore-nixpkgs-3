From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: we package waf, no reason to inline it
Date: Mon, 10 Apr 2017 06:36:34 +0000
Message-ID: <24790.patch.99e42dd06048@nixpkgs.nixlore.dev>
In-Reply-To: <24790@nixpkgs.nixlore.dev>
References: <24790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24790/commits/99e42dd06048475d799bab5f5e6ec4a5da630312
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 3a5313b78279..b58c00e91e69 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, fetchFromGitHub, makeWrapper
 , docutils, perl, pkgconfig, python3, which, ffmpeg_3_2
-, freefont_ttf, freetype, libass, libpthreadstubs
+, freefont_ttf, freetype, libass, libpthreadstubs, waf
 , lua, lua5_sockets, libuchardet, libiconv ? null, darwin
 
 , x11Support ? true,
@@ -68,16 +68,7 @@ assert jackaudioSupport   -> available libjack2;
 assert vaapiSupport       -> available libva;
 assert drmSupport         -> available libdrm;
 
-let
-  # Purity: Waf is normally downloaded by bootstrap.py, but
-  # for purity reasons this behavior should be avoided.
-  wafVersion = "1.8.12";
-  waf = fetchurl {
-    urls = [ "http://waf.io/waf-${wafVersion}"
-             "http://www.freehackers.org/~tnagy/release/waf-${wafVersion}" ];
-    sha256 = "12y9c352zwliw0zk9jm2lhynsjcf5jy0k1qch1c1av8hnbm2pgq1";
-  };
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   name = "mpv-${version}";
   version = "0.24.0";
 
