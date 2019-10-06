From: "TheSirC" <TheSirC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris fails to find Vulkan or OpenGL libraries
Date: Sun, 06 Oct 2019 12:45:17 +0000
Message-ID: <69037.c538743749@nixpkgs.nixlore.dev>
In-Reply-To: <69037@nixpkgs.nixlore.dev>
References: <69037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69037#issuecomment-538743749
X-GitHub-Login: TheSirC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the bug too if that is useful.

#### Output of `nix run nixpkgs.lutris -c lutris`

```
2019-10-06 14:41:54,247: Running Lutris 0.5.3
2019-10-06 14:41:54,247: Using X.Org
2019-10-06 14:41:54,247: Running Mesa driver 18.3.4 on AMD Radeon(TM) HD 8800 Series (PITCAIRN, DRM 3.32.0, 5.2.17, LLVM 7.0.1) (0x6810)
2019-10-06 14:41:54,247: GPU: 1002:6810 174B:E271 using amdgpu drivers
2019-10-06 14:41:54,248: GPU: 8086:0412 1043:8534 using i915 drivers
2019-10-06 14:41:54,248: i386 libGL.so.1 missing (needed by opengl)
2019-10-06 14:41:54,248: x86_64 libGL.so.1 missing (needed by opengl)
2019-10-06 14:41:54,248: i386 libvulkan.so.1 missing (needed by vulkan)
2019-10-06 14:41:54,248: x86_64 libvulkan.so.1 missing (needed by vulkan)

```

#### Metadata
 * system: "x86_64-linux"
 * host os: Linux 5.2.17, NixOS, 19.03 (Koi)
 * multi-user?: no
 * sandbox: no
 * version: nix-env (Nix) 2.2.2
