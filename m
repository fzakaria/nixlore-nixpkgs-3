From: "dmitryrn" <dmitryrn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: Ryujinx
Date: Tue, 07 Jul 2020 23:18:00 +0000
Message-ID: <85684.c655187784@nixpkgs.nixlore.dev>
In-Reply-To: <85684@nixpkgs.nixlore.dev>
References: <85684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85684#issuecomment-655187784
X-GitHub-Login: dmitryrn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried in Ubuntu 20.04 inside VMware fusion with MacOS as root OS. When I trying to launch a game:
```logs
00:00:00.022 | Application Main: Ryujinx Version: 1.0.4864
00:00:00.026 | Application Main: Operating System: Linux 5.4.0-40-generic #44-Ubuntu SMP Tue Jun 23 00:01:04 UTC 2020 (X64)
00:00:00.026 | Application Main: CPU: Intel(R) Core(TM) i7-9750H CPU @ 2.60GHz
00:00:00.026 | Application Main: Total RAM: 11954 MB
00:00:00.128 | Application LoadApplication: Using Firmware Version: 10.0.0
00:00:00.128 | Application LoadApplication: Loading as XCI.
00:00:00.164 | Application AddAocData: Found AddOnContent with TitleId 01006F800232712D
00:00:00.164 | Application AddAocData: Found AddOnContent with TitleId 01006F800232712C
00:00:00.183 | Loader LoadExeFs: Loading rtld...
00:00:00.187 | Loader LoadExeFs: Loading main...
00:00:00.713 | Loader LoadExeFs: Loading subsdk0...
00:00:00.751 | Loader LoadExeFs: Loading sdk...
00:00:00.874 | Ptc Initialize: Initializing Profiled Persistent Translation Cache (enabled: False).
00:00:00.989 | Loader LoadNsos: Loading image 0 at 0x0000000008000000...
00:00:00.990 | Loader LoadNsos: Loading image 1 at 0x0000000008004000...
00:00:01.135 | Loader LoadNsos: Loading image 2 at 0x000000000bc39000...
00:00:01.185 | Loader LoadNsos: Loading image 3 at 0x000000000c346000...
00:00:01.320 | Application EnsureSaveData: Ensuring required savedata exists.
00:00:01.373 | Loader LoadNca: Application Loaded: Animal Crossing: New Horizons v1.1.0 [01006f8002326000] [64-bit]
00:00:01.384 | GUI.WindowThread Hid InitController: Connected ControllerType JoyconPair to PlayerIndex Player1
00:00:01.686 | Application Glib_UnhandledException: Unhandled exception caught: System.InvalidCastException: Unable to cast object of type 'OpenTK.Platform.X11.X11WindowInfo' to type 'OpenTK.Platform.Linux.LinuxWindowInfo'.
   at OpenTK.Platform.Linux.LinuxFactory.CreateGLContext(GraphicsMode mode, IWindowInfo window, IGraphicsContext shareContext, Boolean directRendering, Int32 major, Int32 minor, GraphicsContextFlags flags)
   at OpenTK.Graphics.GraphicsContext..ctor(GraphicsMode mode, IWindowInfo window, IGraphicsContext shareContext, Int32 major, Int32 minor, GraphicsContextFlags flags)
   at OpenTK.Graphics.GraphicsContext..ctor(GraphicsMode mode, IWindowInfo window, Int32 major, Int32 minor, GraphicsContextFlags flags)
   at OpenTK.GLWidget.Initialize()
   at OpenTK.GLWidget.OnDrawn(Context cr)
   at Gtk.Widget.Drawn_cb(IntPtr inst, IntPtr cr)

```
