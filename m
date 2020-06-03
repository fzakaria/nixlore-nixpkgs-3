From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bumblebee with legacy nvidia driver
Date: Wed, 03 Jun 2020 18:04:58 +0000
Message-ID: <30185.c638367356@nixpkgs.nixlore.dev>
In-Reply-To: <30185@nixpkgs.nixlore.dev>
References: <30185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30185#issuecomment-638367356
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> boot.kernelPackages = pkgs.linuxPackages.extend (self: super: {
>   nvidia_x11 = super.nvidia_x11_legacy390;
> });
> ```

With this I'm able to use nvidia acceleration using `primusrun`.
But only under `root` or `sudo`. But this seems to be [a different unsolved problem](https://github.com/NixOS/nixpkgs/issues/20009).
