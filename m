From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMDGPU driver doesn't work on Pitcairn GPU. [6.topic: nixos]
Date: Sun, 25 Mar 2018 01:53:24 +0000
Message-ID: <31301.c375939220@nixpkgs.nixlore.dev>
In-Reply-To: <31301@nixpkgs.nixlore.dev>
References: <31301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31301#issuecomment-375939220
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this problem with `amdgpu` on my multimedia PC, which uses an RX 580.

I noticed that in the [amdgpu-pro](https://github.com/NixOS/nixpkgs/blob/68dda232d2ca09a6609f8dfd5d24d8c195617d24/nixos/modules/hardware/video/amdgpu-pro.nix) module, there are some lines related to adding firmware, but [none for amdgpu](https://github.com/NixOS/nixpkgs/blob/b4821ece01818a4702b332e9bc54b093c50d5d7a/nixos/modules/hardware/video/amdgpu.nix)

It's also part of `linux-firmware-nonfree`.

This might be a silly question, and we might be looking at separate issues, but does enabling redistributable firmware make any difference for you guys? It resolved the issue for me (with none of the other fixes mentioned in this thread applied).
