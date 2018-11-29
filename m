From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable MLX5_CORE_EN when possible
Date: Thu, 29 Nov 2018 18:57:08 +0000
Message-ID: <49470.c442951563@nixpkgs.nixlore.dev>
In-Reply-To: <49470@nixpkgs.nixlore.dev>
References: <49470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49470#issuecomment-442951563
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 it's meant to work with 4.18, but it's possible that it could work with newer releases.  It also needs a kernel with a non-standard config `KALLSYMS_ALL y`:

https://github.com/corngood/nixpkgs/blob/master/nixos/modules/hardware/video/amdgpu-pro.nix#L18

As it is now it would make sense to limit it to 4.18.  I'll try to find out why `linuxPackages_4_18.amdgpu-pro` is failing.
