From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xf86videoamdgpu init at 1.1.0
Date: Sat, 20 Aug 2016 01:47:51 +0000
Message-ID: <17857.patch.cb76901c82f3@nixpkgs.nixlore.dev>
In-Reply-To: <17857@nixpkgs.nixlore.dev>
References: <17857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17857/commits/cb76901c82f320fd1895ceb8d8f6942771ecfcd7
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/default.nix | 12 ++++++++++++
 pkgs/top-level/release.nix        |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 4a2ac2469d82..41eedd81a369 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -1722,6 +1722,18 @@ let
     meta.platforms = stdenv.lib.platforms.unix;
   }) // {inherit fontsproto libpciaccess randrproto renderproto videoproto xextproto xorgserver xproto ;};
 
+  xf86videoamdgpu = (mkDerivation "xf86videoamdgpu" {
+    name = "xf86-video-amdgpu-1.1.0";
+    builder = ./builder.sh;
+    src = fetchurl {
+      url = mirror://xorg/individual/driver/xf86-video-amdgpu-1.1.0.tar.bz2;
+      sha256 = "0cbrqpmi1hgbsi0i93v0yp7lv3wf4s0vbdlrj19cxmglv7gd1xb9";
+    };
+    buildInputs = [pkgconfig fontsproto libdrm udev libpciaccess randrproto renderproto videoproto xextproto xf86driproto xorgserver xproto ];
+    configureFlags = "--with-xorg-conf-dir=$(out)/share/X11/xorg.conf.d";
+    meta.platforms = stdenv.lib.platforms.unix;
+  }) // {inherit fontsproto libdrm udev libpciaccess randrproto renderproto videoproto xextproto xf86driproto xorgserver xproto ;};
+
   xf86videocirrus = (mkDerivation "xf86videocirrus" {
     name = "xf86-video-cirrus-1.5.3";
     builder = ./builder.sh;
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 4ae5951ceff5..abcf2df24ccf 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -302,6 +302,7 @@ let
         xf86inputsynaptics = linux;
         xf86videoati = linux;
         xf86videocirrus = linux;
+        xf86videoamdgpu = linux;
         xf86videointel = linux;
         xf86videonv = linux;
         xf86videovesa = linux;
