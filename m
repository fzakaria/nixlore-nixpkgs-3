From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken vulkan surface type VK_KHR_xcb_surface with nvidia_x11 version 390.48
Date: Sat, 04 Aug 2018 05:38:45 +0000
Message-ID: <39149.c410425494@nixpkgs.nixlore.dev>
In-Reply-To: <39149@nixpkgs.nixlore.dev>
References: <39149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39149#issuecomment-410425494
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intel GPU driver (and NVidia 384.x) do not try to load libxcb-glx.
```
 Presentable Surfaces:
=====================
GPU id       : 0 (Intel(R) HD Graphics 630 (Kaby Lake GT2))
Surface type : VK_KHR_xcb_surface
Formats:                count = 2
        B8G8R8A8_SRGB
        B8G8R8A8_UNORM
Present Modes:          count = 3
        IMMEDIATE_KHR
        MAILBOX_KHR
        FIFO_KHR
```
So, why does NVidia 390.x need to load libxcb-glx?
