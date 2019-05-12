From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draftsight: 2018SP2 -> 2019SP0
Date: Sun, 12 May 2019 13:22:10 +0000
Message-ID: <58666.c491595626@nixpkgs.nixlore.dev>
In-Reply-To: <58666@nixpkgs.nixlore.dev>
References: <58666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58666#issuecomment-491595626
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get past the harfbuzz error merely with this:

```diff
diff --git a/pkgs/applications/graphics/draftsight/default.nix b/pkgs/applications/graphics/draftsight/default.nix
index e22580646c4..0314168431a 100644
--- a/pkgs/applications/graphics/draftsight/default.nix
+++ b/pkgs/applications/graphics/draftsight/default.nix
@@ -2,7 +2,7 @@
   dbus, alsaLib, cups, fontconfig, glib, icu, libpng12,
   xkeyboard_config, zlib, libxslt, libxml2, sqlite, orc,
   libX11, libXcursor, libXrandr, libxcb, libXi, libSM, libICE,
-  libXrender, libXcomposite }:
+  libXrender, libXcomposite, harfbuzz }:

 let version = "2019SP0"; in
 stdenv.mkDerivation {
@@ -74,7 +74,7 @@ stdenv.mkDerivation {
     dbus alsaLib cups.lib fontconfig glib icu libpng12
     xkeyboard_config zlib libxslt libxml2 sqlite orc libX11
     libXcursor libXrandr libxcb libXi libSM libICE libXrender
-    libXcomposite ];
+    libXcomposite harfbuzz ];

   meta = with stdenv.lib; {
     description = "2D design & drafting application, meant to be similar to AutoCAD";
```

but I am then stuck with this familiar error...

```
terminate called after throwing an instance of 'std::runtime_error'
  what():  This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Available platform plugins are: linuxfb, minimal, offscreen, vnc, xcb.

Reinstalling the application may fix this problem.
Aborted
```

I have dealt with this before but I completely forget how I fixed it.
