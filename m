From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove v4l
Date: Thu, 13 Feb 2020 10:24:11 +0000
Message-ID: <80005.patch.998495df81fc@nixpkgs.nixlore.dev>
In-Reply-To: <80005@nixpkgs.nixlore.dev>
References: <80005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80005/commits/998495df81fcc115b53d4afb9ddd11e0fef121ab
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/zoom-us/default.nix          | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index d3825870c164..d22c1cefc2f4 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -6,7 +6,6 @@
 , qttools, qtwayland, qtwebchannel, qtwebengine
 # Runtime
 , coreutils, libjpeg_turbo, pciutils, procps, utillinux
-, enableV4l ? false, libv4l
 , pulseaudioSupport ? true, libpulseaudio ? null
 }:
 
@@ -105,7 +104,7 @@ in mkDerivation {
     # --run "cd ${placeholder "out"}/share/zoom-us"
     # ^^ unfortunately, breaks run arg into multiple array elements, due to
     # some bad array propagation. We'll do that in bash below
-  ] ++ stdenv.lib.optional enableV4l ''--prefix LD_PRELOAD : ${libv4l}/lib/libv4l/v4l2convert.so'';
+  ];
 
   postFixup = ''
     # Zoom expects "zopen" executable (needed for web login) to be present in CWD. Or does it expect
