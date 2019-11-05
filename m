From: "adrianparvino" <adrianparvino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Tue, 05 Nov 2019 10:47:08 +0000
Message-ID: <66601.c549769454@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-549769454
X-GitHub-Login: adrianparvino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is amazing but https://github.com/eadwu/nixpkgs/pull/17 makes games see the NVidia Vulkan API even when render offloading is off.

```
__NV_PRIME_RENDER_OFFLOAD=0 __VK_LAYER_NV_optimus=non_NVIDIA_only  nix run nixpkgs.vulkan-tools -c vulkaninfo | ag 1050
                GPU id       : 1 (GeForce GTX 1050)
                GPU id       : 1 (GeForce GTX 1050)
                GPU id       : 1 (GeForce GTX 1050)
                GPU id       : 1 (GeForce GTX 1050)
                GPU id       : 1 (GeForce GTX 1050)
                GPU id       : 1 (GeForce GTX 1050)
GPU id       : 1 (GeForce GTX 1050)
GPU id       : 1 (GeForce GTX 1050)
                        GeForce GTX 1050 (ID: 0)
                GeForce GTX 1050 (ID: 0)
                        GeForce GTX 1050 (ID: 0)
        deviceName     = GeForce GTX 1050
```
