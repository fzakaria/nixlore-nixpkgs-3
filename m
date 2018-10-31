From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi won't work with intel hd graphics
Date: Wed, 31 Oct 2018 00:05:30 +0000
Message-ID: <48807.c434515004@nixpkgs.nixlore.dev>
In-Reply-To: <48807@nixpkgs.nixlore.dev>
References: <48807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48807#issuecomment-434515004
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok I bootet into Fedora and there was no va-driver installed but it was still better:

http://ix.io/1quL

Here the main differences:
(fedora)

> Graphics Feature Status
> Canvas: Hardware accelerated
> Flash: Hardware accelerated
> Flash Stage3D: Hardware accelerated
> Flash Stage3D Baseline profile: Hardware accelerated
> Compositing: Hardware accelerated
> Multiple Raster Threads: Enabled
> WebGL: Hardware accelerated
> WebGL2: Hardware accelerated

here nixos:

> Canvas: Software only, hardware acceleration unavailable
> CheckerImaging: Disabled
> Flash: Software only, hardware acceleration unavailable
> Flash Stage3D Baseline profile: Software only, hardware acceleration unavailable
> Compositing: Software only, hardware acceleration unavailable
> Multiple Raster Threads: Unavailable
> WebGL: Unavailable
> WebGL2: Unavailable

any Ideas what could be the problem here?

> [1956:1956:1031/005151.439199:ERROR:gl_context_glx.cc(186)] : Failed to create GL context with glXCreateContextAttribsARB.
> [1956:1956:1031/005151.439269:ERROR:gpu_info_collector.cc(51)] : gl::init::CreateGLContext failed
> [1956:1956:1031/005151.439279:ERROR:gpu_info_collector.cc(119)] : Could not create context for info collection.
> [1956:1956:1031/005151.439291:ERROR:gpu_init.cc(96)] : gpu::CollectGraphicsInfo failed (fatal).
> GpuProcessHostUIShim: The GPU process exited with code 1024.

Fedora:

> Sandboxed	true
> GPU0	VENDOR = 0x8086 [Intel Open Source Technology Center], DEVICE= 0x1616 [Mesa DRI Intel(R) HD Graphics 5500 (Broadwell GT2) ] *ACTIVE*

vs Nixos:

> Sandboxed	false
> GPU0	VENDOR = 0x0000, DEVICE= 0x0000
