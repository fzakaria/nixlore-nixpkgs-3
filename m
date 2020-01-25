From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Sat, 25 Jan 2020 04:44:50 +0000
Message-ID: <66601.c578376608@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-578376608
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to get some things about offloading Chromium before the system hanged, looks like it works? Or at least somewhat works. The only problem is that it only looks like one process is shown in `nvidia-smi`.

`vivaldi://gpu` [partial] info dump
```
Graphics Feature Status
Canvas: Hardware accelerated
Flash: Hardware accelerated
Flash Stage3D: Hardware accelerated
Flash Stage3D Baseline profile: Hardware accelerated
Compositing: Hardware accelerated
Multiple Raster Threads: Enabled
Out-of-process Rasterization: Disabled
OpenGL: Enabled
Hardware Protected Video Decode: Unavailable
Rasterization: Software only. Hardware acceleration disabled
Skia Renderer: Enabled
Video Decode: Unavailable
Viz Display Compositor: Enabled
Vulkan: Disabled
WebGL: Hardware accelerated
WebGL2: Hardware accelerated
...
Version Information
Data exported	2020-01-25T04:33:37.536Z
Chrome version	Chrome/80.0.3987.67
Operating system	Linux 5.4.14-hardened
...
Driver Information
Initialization time	156
In-process GPU	false
Passthrough Command Decoder	false
Sandboxed	true
GPU0	VENDOR= 0x0000 [NVIDIA Corporation], DEVICE=0x0000 [GeForce GTX 1050 Ti with Max-Q Design/PCIe/SSE2] *ACTIVE*
Optimus	false
AMD switchable	false
Driver vendor	NVIDIA
Driver version	440.44
GPU CUDA compute capability major version	0
```
