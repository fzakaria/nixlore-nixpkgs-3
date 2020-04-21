From: "evertedsphere" <evertedsphere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package request: Ryujinx
Date: Tue, 21 Apr 2020 14:35:40 +0000
Message-ID: <85684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85684
X-GitHub-Login: evertedsphere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
"Experimental Nintendo Switch Emulator written in C#"

**Metadata**

* homepage URL: https://github.com/ReaperOfSouls1909/Ryujinx
* source URL: https://github.com/ReaperOfSouls1909/Ryujinx
* license: MIT
* platforms: Linux

I've tried to package it myself (building with `dotnet publish -r linux-x64` then `autoPatchelf`-ing the resulting binaries) and it loads a GUI just fine, but I'm getting runtime errors when I try to play a game that I don't know how to fix. There's prebuilt versions available as well, but I run into the same errors whether I use that or compile on my own. The latest one I got is this:

```
00:00:00.143 | Application LoadApplication: Loading as XCI.
00:00:00.400 | ServiceTime InitializeLocationNameCache: TimeZoneBinary system title not found! TimeZone conversions will not work, provide the system archive to fix this error. (See https://github.com/Ryujinx/Ryujinx#requirements for more information)
00:00:00.450 | Loader LoadExeFs: Loading rtld...
00:00:00.452 | Loader LoadExeFs: Loading main...
00:00:00.913 | Loader LoadExeFs: Loading subsdk0...
00:00:01.039 | Loader LoadExeFs: Loading sdk...
00:00:01.089 | ServiceTime InitializeLocationNameCache: TimeZoneBinary system title not found! TimeZone conversions will not work, provide the system archive to fix this error. (See https://github.com/Ryujinx/Ryujinx#requirements for more information)
00:00:01.201 | Loader LoadStaticObjects: Loading image 0 at 0x0000000008000000...
00:00:01.202 | Loader LoadStaticObjects: Loading image 1 at 0x0000000008004000...
00:00:01.246 | Loader LoadStaticObjects: Loading image 2 at 0x000000000babb000...
00:00:01.253 | Loader LoadStaticObjects: Loading image 3 at 0x000000000c1c8000...
00:00:01.278 | Application EnsureSaveData: Ensuring required savedata exists.
00:00:01.385 | Loader LoadNca: Application Loaded: Animal Crossing: New Horizons v1.0.0 [01006f8002326000] [64-bit]
00:00:01.389 | GUI.WindowThread Hid InitController: Connected ControllerType Handheld to PlayerIndex Handheld
00:00:01.565 | Application Glib_UnhandledException: Unhandled exception caught: System.InvalidCastException: Unable to cast object of type 'OpenTK.Platform.X11.X11WindowInfo' to type 'OpenTK.Platform.Linux.LinuxWindowInfo'.
   at OpenTK.Platform.Linux.LinuxFactory.CreateGLContext(GraphicsMode mode, IWindowInfo window, IGraphicsContext shareContext, Boolean directRendering, Int32 major, Int32 minor, GraphicsContextFlags flags)
   at OpenTK.Graphics.GraphicsContext..ctor(GraphicsMode mode, IWindowInfo window, IGraphicsContext shareContext, Int32 major, Int32 minor, GraphicsContextFlags flags)
   at OpenTK.Graphics.GraphicsContext..ctor(GraphicsMode mode, IWindowInfo window, Int32 major, Int32 minor, GraphicsContextFlags flags)
   at OpenTK.GLWidget.Initialize()
   at OpenTK.GLWidget.OnDrawn(Context cr)
   at Gtk.Widget.Drawn_cb(IntPtr inst, IntPtr cr)
```

which I believe has [something to do with OpenGL](https://www.reddit.com/r/Ryujinx/comments/fo81vs/ryujinx_crashes_loading_games_on_the_acnh_build/).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85684
