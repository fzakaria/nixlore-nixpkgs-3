From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Mon, 30 Nov 2026 11:22:18 +0000
Message-ID: <584562.c7276931710@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7276931710
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130112218.NNlFT5__CBJ8EN98yzpwrUBzy87N1iQVIuZvTTrFKhY@z>

@mandeepsan Thanks for confirming that WebGL works now. I reproduced the same split in a VM: WebGL rendered successfully even though Vulkan initialization failed. Ladybird uses Vulkan for GPU page painting, which could explain why the CPU-painting banner is still showing.

Could you try the same cached build with both wrappers? The earlier `nixVulkanIntel` test was before the sandbox fix for nixGL’s driver manifests.

```sh
VK_LOADER_DEBUG=error,warn,driver LADYBIRD_SANDBOX_DEBUG=1 \
  nixGLIntel nixVulkanIntel \
  /nix/store/znay51qkg54sd5jxr6iga0s7sakzz8y2-ladybird-2026.48.1/bin/Ladybird \
  --temporary-profile about:support
```

Could you share what the `gpu_painting` row under **Platform features** says, and whether the CPU-painting banner is still visible? If it is, please include any Vulkan loader errors and nearby `Compositor` sandbox refusals. That should help distinguish a driver discovery failure from a failure to initialize the Intel device.
