From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openra: 20180307 -> 20180923
Date: Sun, 30 Sep 2018 16:02:18 +0000
Message-ID: <47545.c425731228@nixpkgs.nixlore.dev>
In-Reply-To: <47545@nixpkgs.nixlore.dev>
References: <47545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47545#issuecomment-425731228
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are so right, setting TERM to xterm gets rid of that error, unfortunately, it is just to allow another one surface:
```bash
$ result/bin/openra

(process:1012): Gtk-WARNING **: 02:01:17.342: Locale not supported by C library.
        Using the fallback 'C' locale.
Gtk-Message: 02:01:17.344: Failed to load module "unity-gtk-module"
Gtk-Message: 02:01:17.344: Failed to load module "canberra-gtk-module"
Gtk-Message: 02:01:17.413: GtkDialog mapped without a transient parent. This is discouraged.
Platform is Linux
Engine version is release-20180923
Using SDL 2 with OpenGL renderer
Desktop resolution: 1920x1080
No custom resolution provided, using desktop resolution
Using resolution: 1920x1080
Using window scale 1.00
Exception of type `System.InvalidOperationException`: Can not create OpenGL context. (Error: Invalid window)
  at OpenRA.Platforms.Default.Sdl2GraphicsContext.InitializeOpenGL () [0x00065] in <7b44588b0f7e4dfd9f5e652014f9eff0>:0 
  at OpenRA.Platforms.Default.ThreadedGraphicsContext.RenderThread (System.Object contextObject) [0x0002a] in <7b44588b0f7e4dfd9f5e652014f9eff0>:0 
  at System.Threading.ThreadHelper.ThreadStart_Context (System.Object state) [0x00025] in <044e611d6bd84e32a8798850006421d9>:0 
  at System.Threading.ExecutionContext.RunInternal (System.Threading.ExecutionContext executionContext, System.Threading.ContextCallback callback, System.Object state, System.Boolean preserveSyncCtx) [0x00071] in <044e611d6bd84e32a8798850006421d9>:0 
  at System.Threading.ExecutionContext.Run (System.Threading.ExecutionContext executionContext, System.Threading.ContextCallback callback, System.Object state, System.Boolean preserveSyncCtx) [0x00000] in <044e611d6bd84e32a8798850006421d9>:0 
  at System.Threading.ExecutionContext.Run (System.Threading.ExecutionContext executionContext, System.Threading.ContextCallback callback, System.Object state) [0x0002b] in <044e611d6bd84e32a8798850006421d9>:0 
  at System.Threading.ThreadHelper.ThreadStart (System.Object obj) [0x0000f] in <044e611d6bd84e32a8798850006421d9>:0 

[ERROR] FATAL UNHANDLED EXCEPTION: System.InvalidOperationException: Can not create OpenGL context. (Error: Invalid window)
  at OpenRA.Platforms.Default.Sdl2GraphicsContext.InitializeOpenGL () [0x00065] in <7b44588b0f7e4dfd9f5e652014f9eff0>:0 
  at OpenRA.Platforms.Default.ThreadedGraphicsContext.RenderThread (System.Object contextObject) [0x0002a] in <7b44588b0f7e4dfd9f5e652014f9eff0>:0 
  at System.Threading.ThreadHelper.ThreadStart_Context (System.Object state) [0x00025] in <044e611d6bd84e32a8798850006421d9>:0 
  at System.Threading.ExecutionContext.RunInternal (System.Threading.ExecutionContext executionContext, System.Threading.ContextCallback callback, System.Object state, System.Boolean preserveSyncCtx) [0x00071] in <044e611d6bd84e32a8798850006421d9>:0 
  at System.Threading.ExecutionContext.Run (System.Threading.ExecutionContext executionContext, System.Threading.ContextCallback callback, System.Object state, System.Boolean preserveSyncCtx) [0x00000] in <044e611d6bd84e32a8798850006421d9>:0 
  at System.Threading.ExecutionContext.Run (System.Threading.ExecutionContext executionContext, System.Threading.ContextCallback callback, System.Object state) [0x0002b] in <044e611d6bd84e32a8798850006421d9>:0 
  at System.Threading.ThreadHelper.ThreadStart (System.Object obj) [0x0000f] in <044e611d6bd84e32a8798850006421d9>:0 
```
