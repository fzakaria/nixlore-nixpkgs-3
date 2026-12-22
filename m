From: "aoqia194" <aoqia194@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: gpu process crashing on startup with amdgpu
Date: Tue, 22 Dec 2026 22:52:14 +0000
Message-ID: <605771.c7970798683@nixpkgs.nixlore.dev>
In-Reply-To: <605771@nixpkgs.nixlore.dev>
References: <605771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605771#issuecomment-7970798683
X-GitHub-Login: aoqia194
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@max06 Using the current nixos-unstable vivaldi package results in the same problem (for me at least):
```
Graphics Feature Status
=======================
*   Canvas: Software only. Hardware acceleration disabled
*   Direct Rendering Display Compositor: Disabled
*   Compositing: Software only. Hardware acceleration disabled
*   Multiple Raster Threads: Disabled
*   OpenGL: Disabled
*   Rasterization: Software only. Hardware acceleration disabled
*   Raw Draw: Disabled
*   Skia Graphite: Disabled
*   TreesInViz: Disabled
*   Video Decode: Software only. Hardware acceleration disabled
*   Video Encode: Software only. Hardware acceleration disabled
*   Vulkan: Disabled
*   WebGL: Disabled
*   WebGPU: Disabled
*   WebGPU interop: Disabled
*   WebNN: Disabled
```

The chrome version vivaldi reports (just in case you need it): `Chrome/156.0.8078.99`

Running from the terminal again works just fine, so it must be something related to vivaldi not having some required environment variables for whatever reason. I'm not sure how this could happen by just updating to 26.11 though, it's so confusing.
