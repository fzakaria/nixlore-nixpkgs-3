From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/50] gnuradio: enable using comedilib if not null
Date: Sun, 05 Apr 2020 21:48:56 +0000
Message-ID: <84401.patch.202fc708229f@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/202fc708229fadca847efaac6c0bdc0e92d70d04
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 7fffc5632967..3256ec6f1dbb 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -34,8 +34,8 @@
 , alsaLib ? null
 , libjack2 ? null
 , CoreAudio ? null # audio
-# TODO: package https://github.com/Linux-Comedi/comedilib
 , enableComedi ? false
+, comedilib ? null # not yet packaged: https://github.com/NixOS/nixpkgs/pull/84243
 , enableChannels ? true
 , enableNoaa ? true
 , enablePager ? true
@@ -113,7 +113,7 @@ stdenv.mkDerivation rec {
     ++ optionals (enableAudio && stdenv.isLinux) [ alsaLib libjack2 ] 
     ++ optionals (enableAudio && stdenv.isDarwin) [ CoreAudio ]
     ++ optionals (enableQtgui) [ qt4 qwt ]
-    # ++ optionals (enableComedi) [ comedilib ] # not yet packaged, see TODO at top
+    ++ optionals (enableComedi) [ comedilib ] # not yet packaged, see https://github.com/NixOS/nixpkgs/pull/84243
   ;
 
   enableParallelBuilding = true;
