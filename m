From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.3.4 -> 2.4
Date: Fri, 26 Oct 2018 22:27:28 +0000
Message-ID: <48872.c433559636@nixpkgs.nixlore.dev>
In-Reply-To: <48872@nixpkgs.nixlore.dev>
References: <48872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48872#issuecomment-433559636
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xpra seems to be broken. This patch solved the first couple issues:

```diff
diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
index f6d6a0f50b0..8b0d70c473b 100644
--- a/pkgs/tools/X11/xpra/default.nix
+++ b/pkgs/tools/X11/xpra/default.nix
@@ -70,7 +70,7 @@ in buildPythonApplication rec {
   preFixup = ''
     gappsWrapperArgs+=(
       --set XPRA_INSTALL_PREFIX "$out"
-      --prefix LD_LIBRARY_PATH : ${libfakeXinerama}/lib
+      --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ libfakeXinerama xorg.libXdamage xorg.libXfixes xorg.libXext xorg.libX11 ]}
       --prefix PATH : ${stdenv.lib.makeBinPath [ getopt xorgserver xauth which utillinux pulseaudio ]}
     )
   '';
```

But then I get

```
$ result/bin/xpra start ssh/infinisil@infinisil.com --start-child=xterm
2018-10-27 00:23:50,014 Xpra gtk3 client version 2.4-r20681 64-bit
2018-10-27 00:23:50,015  running on Linux
2018-10-27 00:23:50,016  window manager is 'xmonad'
2018-10-27 00:23:50,049 Warning: failed to import opencv:
2018-10-27 00:23:50,049  No module named 'cv2'
2018-10-27 00:23:50,050  webcam forwarding is disabled
2018-10-27 00:23:50,513 GStreamer version 1.14.2 for Python 3.6.6 64-bit
2018-10-27 00:23:50,584 Warning: failed to load the GTK3 notification class
2018-10-27 00:23:50,584  Namespace Notify not available
2018-10-27 00:23:50,784 Warning: cannot import native OpenGL module
2018-10-27 00:23:50,784  No module named 'OpenGL'
2018-10-27 00:23:50,784 Warning: no OpenGL backends found
xpra initialization error:
 connection failed: No module named 'paramiko'
```

And I have no idea how to fix this. Ping @offlinehacker @numinit 

This package should probably be marked broken until this can be fixed
