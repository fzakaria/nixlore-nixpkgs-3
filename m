From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/50] gnuradio.plugins.osmosdr: cleanup deps and add feature arguments
Date: Sun, 05 Apr 2020 21:49:09 +0000
Message-ID: <84401.patch.fcee9a05702d@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/fcee9a05702d4de75137042f26f5d4fe1c98c6bc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../radio/gnuradio/plugins/osmosdr.nix        | 79 ++++++++++++++-----
 1 file changed, 58 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix b/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix
index f31f7ad0c13e..f58ce6ae4b90 100644
--- a/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/osmosdr.nix
@@ -6,13 +6,32 @@
 , pythonSupport ? true
 , python
 , swig
-, airspy
 , gnuradio
-, hackrf
-, libbladeRF
-, rtl-sdr
-, soapysdr-with-plugins
-, uhd
+# TODO: not avalable because https://cgit.osmocom.org/osmo-sdr/ is not packaged
+, enableOsmoSDR ? false
+, enableFcd ? true
+# TODO: not available because https://github.com/dl1ksv/gr-fcdproplus is not packaged
+, enableFcdPp ? false
+# IQ file source & sink support
+, enableFile ? true
+, enableRtlsdr ? true
+, rtl-sdr ? null
+, enableUhd ? true
+, uhd ? null
+# TODO: not available because https://cgit.osmocom.org/libmirisdr/ is not packaged
+, enableMiri ? false
+, enableHackrf ? true
+, hackrf ? null
+, enableBladerf ? true
+, libbladeRF ? null
+, enableRfspace ? true
+, enableAirspy ? true
+, airspy ? null
+, enableSoapy ? true
+, soapysdr-with-plugins ? null
+, enableRedpitaya ? true
+# TODO: not available (probably) because https://github.com/myriadrf/libfreesrp is not packaged
+, enableFreesrp ? false
 }:
 
 assert pythonSupport -> python != null && swig != null;
@@ -24,6 +43,8 @@ let
   else # if gnuradio.branch == "3.8" then
    "1rdx7fa0xiq0qmgrrbby7z1bblmqhl9qh9jqpsznzxkx91f17ypd"
   ;
+  inherit (stdenv.lib) optionals;
+  onOffBool = b: if b then "ON" else "OFF";
 in
 
 stdenv.mkDerivation rec {
@@ -36,28 +57,44 @@ stdenv.mkDerivation rec {
     sha256 = src_hash;
   };
 
+  propagatedBuildInputs = optionals (pythonSupport) [
+    (python.withPackages (ps: with ps; [
+      cheetah
+    ]))
+  ];
+
   nativeBuildInputs = [
     pkgconfig
-  ];
-  buildInputs = [
     cmake
-    makeWrapper
+  ]
+    ++ optionals (pythonSupport) [ swig ]
+  ;
+  buildInputs = [
     boost
-    airspy
     gnuradio
-    hackrf
-    libbladeRF
-    rtl-sdr
-    uhd
   ]
-    ++ stdenv.lib.optionals stdenv.isLinux [
-      soapysdr-with-plugins
-    ]
-    ++ stdenv.lib.optionals pythonSupport [
-      python
-      swig
-    ]
+    ++ optionals (enableRtlsdr) [ rtl-sdr ]
+    ++ optionals (enableUhd) [ uhd ]
+    ++ optionals (enableHackrf) [ hackrf ]
+    ++ optionals (enableAirspy) [ airspy ]
+    ++ optionals (enableSoapy) [ soapysdr-with-plugins ]
+    ++ optionals (enableBladerf) [ libbladeRF ]
   ;
+  cmakeFlags = [
+    "-DENABLE_OSMO_SDR=${onOffBool enableOsmoSDR}"
+    "-DENABLE_FCD_PP=${onOffBool enableFcdPp}"
+    "-DENABLE_FCD=${onOffBool enableFcd}"
+    "-DENABLE_FILE=${onOffBool enableFile}"
+    "-DENABLE_RTLSDR=${onOffBool enableRtlsdr}"
+    "-DENABLE_UHD=${onOffBool enableUhd}"
+    "-DENABLE_MIRI=${onOffBool enableMiri}"
+    "-DENABLE_HACKRF=${onOffBool enableHackrf}"
+    "-DENABLE_RFSPACE=${onOffBool enableRfspace}"
+    "-DENABLE_AIRSPY=${onOffBool enableAirspy}"
+    "-DENABLE_SOAPY=${onOffBool enableSoapy}"
+    "-DENABLE_REDPITAYA=${onOffBool enableRedpitaya}"
+    "-DENABLE_FREESRP=${onOffBool enableFreesrp}"
+  ];
 
   enableParallelBuilding = true;
 
