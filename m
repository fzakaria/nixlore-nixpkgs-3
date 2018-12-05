From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra-ura: init at 407
Date: Wed, 05 Dec 2018 05:27:02 +0000
Message-ID: <51530.c444363562@nixpkgs.nixlore.dev>
In-Reply-To: <51530@nixpkgs.nixlore.dev>
References: <51530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51530#issuecomment-444363562
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get an OpenGL error on Arch Linux, even with TERM set to xterm and with me building from your latest commit. Here is the precise error:
```bash
Platform is Linux
Engine version is unplugged-cd82382
Using SDL 2 with OpenGL renderer
Desktop resolution: 1920x1080
No custom resolution provided, using desktop resolution
Using resolution: 1920x1080
Using window scale 1.00
Exception of type `System.InvalidOperationException`: Can not create OpenGL context. (Error: Invalid window)
  at OpenRA.Platforms.Default.Sdl2GraphicsContext.InitializeOpenGL () [0x00066] in <b6146d36c4b243a899f101e937603fa4>:0 
  at OpenRA.Platforms.Default.ThreadedGraphicsContext.RenderThread (System.Object contextObject) [0x0002d] in <b6146d36c4b243a899f101e937603fa4>:0 
  at System.Threading.ThreadHelper.ThreadStart_Context (System.Object state) [0x00025] in /build/mono-5.8.0.108/mcs/class/referencesource/mscorlib/system/threading/thread.cs:72 
  at System.Threading.ExecutionContext.RunInternal (System.Threading.ExecutionContext executionContext, System.Threading.ContextCallback callback, System.Object state, System.Boolean preserveSyncCtx) [0x00071] in /build/mono-5.8.0.108/mcs/class/referencesource/mscorlib/system/threading/executioncontext.cs:957 
  at System.Threading.ExecutionContext.Run (System.Threading.ExecutionContext executionContext, System.Threading.ContextCallback callback, System.Object state, System.Boolean preserveSyncCtx) [0x00000] in /build/mono-5.8.0.108/mcs/class/referencesource/mscorlib/system/threading/executioncontext.cs:904 
  at System.Threading.ExecutionContext.Run (System.Threading.ExecutionContext executionContext, System.Threading.ContextCallback callback, System.Object state) [0x0002b] in /build/mono-5.8.0.108/mcs/class/referencesource/mscorlib/system/threading/executioncontext.cs:893 
  at System.Threading.ThreadHelper.ThreadStart (System.Object obj) [0x0000f] in /build/mono-5.8.0.108/mcs/class/referencesource/mscorlib/system/threading/thread.cs:87 

[ERROR] FATAL UNHANDLED EXCEPTION: System.InvalidOperationException: Can not create OpenGL context. (Error: Invalid window)
  at OpenRA.Platforms.Default.Sdl2GraphicsContext.InitializeOpenGL () [0x00066] in <b6146d36c4b243a899f101e937603fa4>:0 
  at OpenRA.Platforms.Default.ThreadedGraphicsContext.RenderThread (System.Object contextObject) [0x0002d] in <b6146d36c4b243a899f101e937603fa4>:0 
  at System.Threading.ThreadHelper.ThreadStart_Context (System.Object state) [0x00025] in /build/mono-5.8.0.108/mcs/class/referencesource/mscorlib/system/threading/thread.cs:72 
  at System.Threading.ExecutionContext.RunInternal (System.Threading.ExecutionContext executionContext, System.Threading.ContextCallback callback, System.Object state, System.Boolean preserveSyncCtx) [0x00071] in /build/mono-5.8.0.108/mcs/class/referencesource/mscorlib/system/threading/executioncontext.cs:957 
  at System.Threading.ExecutionContext.Run (System.Threading.ExecutionContext executionContext, System.Threading.ContextCallback callback, System.Object state, System.Boolean preserveSyncCtx) [0x00000] in /build/mono-5.8.0.108/mcs/class/referencesource/mscorlib/system/threading/executioncontext.cs:904 
  at System.Threading.ExecutionContext.Run (System.Threading.ExecutionContext executionContext, System.Threading.ContextCallback callback, System.Object state) [0x0002b] in /build/mono-5.8.0.108/mcs/class/referencesource/mscorlib/system/threading/executioncontext.cs:893 
  at System.Threading.ThreadHelper.ThreadStart (System.Object obj) [0x0000f] in /build/mono-5.8.0.108/mcs/class/referencesource/mscorlib/system/threading/thread.cs:87 
```
