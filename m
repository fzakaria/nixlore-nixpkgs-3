From: "aoqia194" <aoqia194@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: gpu process crashing on startup with amdgpu
Date: Thu, 24 Dec 2026 21:55:34 +0000
Message-ID: <605771.c8047465049@nixpkgs.nixlore.dev>
In-Reply-To: <605771@nixpkgs.nixlore.dev>
References: <605771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605771#issuecomment-8047465049
X-GitHub-Login: aoqia194
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224215534.6AQCjHU9Iqo5HCWRDpRlyS7luNE1qcsCV8VfmDiQBoQ@z>

Colour me surprised. Today, I launched vivaldi from KRunner and I decided to check the GPU acceleration randomly...
```
Log Messages
============
[13371:13371:1225/081307.432117:ERROR:chromium/ui/ozone/platform/wayland/gpu/wayland_surface_factory.cc:249] : '--ozone-platform=wayland' is not compatible with Vulkan. Consider switching to '--ozone-platform=x11' or disabling Vulkan
[13371:13371:1225/081307.471414:WARNING:chromium/sandbox/policy/linux/sandbox_linux.cc:416] : InitializeSandbox() called with multiple threads in process gpu-process.
[13371:13371:1225/082345.424330:WARNING:chromium/ui/gl/angle_platform_impl.cc:39] : Shader.cpp:767 (resolveCompile): Compiler log: WARNING: 0:3: '
' : extension directive should occur before any non-preprocessor tokens
```

Hardware acceleration was enabled and working fine?? I didn't update my nixos configuration at all, didn't rebuild, and didn't manually update any environment variables either through the configuration or through my shell. What?!

Either something happened in the background of my system which made Vivaldi pick up what it needed for GPU acceleration and the issue still exists, or literally straight magic happened. I am using the same `vivaldi` package version as posted in the previous comment.
