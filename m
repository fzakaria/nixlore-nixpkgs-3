From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chromium: 78.0.3904.108 -> 79.0.3945.79
Date: Thu, 12 Dec 2019 00:30:45 +0000
Message-ID: <75516.c564795256@nixpkgs.nixlore.dev>
In-Reply-To: <75516@nixpkgs.nixlore.dev>
References: <75516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75516#issuecomment-564795256
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't merge, GPU acceleration appears to be broken, at least on NVIDIA and radeon, not sure why.

```
Problems Detected for Hardware GPU
GPU process was unable to boot: GPU access is disabled due to frequent crashes.
Disabled Features: all
```

```
Log Messages
[10254:10254:1212/002809.641113:ERROR:gl_implementation.cc(282)] : Failed to load /nix/store/k5avn68ab928y5im39lhfgq5yhspqs4g-chromium-unwrapped-79.0.3945.79-wv/libexec/chromium/libGLESv2.so: /nix/store/k5avn68ab928y5im39lhfgq5yhspqs4g-chromium-unwrapped-79.0.3945.79-wv/libexec/chromium/libGLESv2.so: cannot open shared object file: No such file or directory
GpuProcessHost: The GPU process exited with code 1024.
[10274:10274:1212/002809.708499:ERROR:gpu_channel_manager.cc(450)] : ContextResult::kFatalFailure: Failed to create shared context for virtualization.
```
