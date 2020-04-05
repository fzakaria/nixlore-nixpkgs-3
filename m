From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/50] gnuradio: fix zeromq detection using cppzmq
Date: Sun, 05 Apr 2020 21:48:55 +0000
Message-ID: <84401.patch.3f4c7450351d@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/3f4c7450351d47cf334309fb0cf057c9c2eb2fee
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index e46482518438..7fffc5632967 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -55,6 +55,7 @@
 , gsl ? null
 , enableWxgui ? true
 , enableZeromq ? true
+, cppzmq ? null # This is just for zmq.hpp - cpp compatibility headers
 , zeromq ? null
 }:
 
@@ -102,7 +103,7 @@ stdenv.mkDerivation rec {
   ]
     ++ optionals (enableFft || enableFilter) [ fftw ]
     ++ optionals (enablePython || enableWxgui || enableQtgui) [ pythonEnv ]
-    ++ optionals (enableZeromq) [ zeromq ]
+    ++ optionals (enableZeromq) [ cppzmq zeromq ]
     ++ optionals (enableVideoSdl) [ SDL ]
     ++ optionals (enableUhd) [ uhd ]
     ++ optionals (enableWavelet) [ gsl ]
@@ -148,8 +149,6 @@ stdenv.mkDerivation rec {
     "-DENABLE_GR_WXGUI=${onOffBool enableWxgui}"
     "-DENABLE_GR_ZEROMQ=${onOffBool enableZeromq}"
   ]
-    # From some reason, zeromq is not detected without this
-    ++ optionals (enableZeromq) [ "-DZEROMQ_INCLUDE_DIRS=${zeromq}/include" ]
     # TODO: Check if needed
     # optionals stdenv.isDarwin [ "-DCMAKE_FRAMEWORK_PATH=${qwt}/lib" ];
   ;
