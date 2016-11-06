From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Sun, 06 Nov 2016 10:11:36 +0000
Message-ID: <19936.c258671434@nixpkgs.nixlore.dev>
In-Reply-To: <19936@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#issuecomment-258671434
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild switch` can be a bit fragile on significant changes, as in many cases "we" aren't careful enough (sometimes there might be upstream packages to blame). EDIT: it must be said that the edge cases can get **very** difficult.

In this particular case, the `/run/opengl-drivers{,32}` symlinks are [setup by](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/opengl.nix#L123) `system.activationScripts`... which is run immediately on `switch`, so it should go badly at least if you switch vendor (like `"nvidia"` <-> `"nouveau"`).

IIRC it used to be done when starting X, so it "only" went bad after restarting it (not done by default)... but I believe in general it isn't possible to always do the opengl switch, because kernel modules are required and major kernel versions may not match.
