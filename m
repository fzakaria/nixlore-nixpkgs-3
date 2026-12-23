From: "aoqia194" <aoqia194@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: gpu process crashing on startup with amdgpu
Date: Wed, 23 Dec 2026 04:08:59 +0000
Message-ID: <605771.c7978873727@nixpkgs.nixlore.dev>
In-Reply-To: <605771@nixpkgs.nixlore.dev>
References: <605771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605771#issuecomment-7978873727
X-GitHub-Login: aoqia194
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@max06 Great success! Testing the version you linked directly works. The GPU internals page shows the ideal expected results here:
```
Graphics Feature Status
=======================
*   Canvas: Hardware accelerated
*   Direct Rendering Display Compositor: Disabled
*   Compositing: Hardware accelerated
*   Multiple Raster Threads: Enabled
*   OpenGL: Enabled
*   Rasterization: Hardware accelerated on all pages
*   Raw Draw: Disabled
*   Skia Graphite: Disabled
*   TreesInViz: Disabled
*   Video Decode: Hardware accelerated
*   Video Encode: Software only. Hardware acceleration disabled
*   Vulkan: Disabled
*   WebGL: Hardware accelerated
*   WebGPU: Hardware accelerated
*   WebGPU interop: Hardware accelerated
*   WebNN: Disabled
```

In any case, whatever has happened since the unstable package and this version fixed it!
