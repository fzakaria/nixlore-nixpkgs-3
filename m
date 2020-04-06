From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xfce: add update script
Date: Mon, 06 Apr 2020 14:49:59 +0000
Message-ID: <84292.c609841747@nixpkgs.nixlore.dev>
In-Reply-To: <84292@nixpkgs.nixlore.dev>
References: <84292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84292#issuecomment-609841747
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently running update.nix will generate a .drv per package. That isn't very fast.
> 
> If you make `update.nix` return a list we can avoid this.
> 
> Look how gnome3's update script takes all the arguments the nix expression needs:
> 
>     * https://github.com/NixOS/nixpkgs/blob/e41a9d21c1c121d41a6b29e0f9e1027f84b87f60/pkgs/desktops/gnome-3/update.nix#L9
> 
> 
> and then puts them into a list:
> 
>     * https://github.com/NixOS/nixpkgs/blob/e41a9d21c1c121d41a6b29e0f9e1027f84b87f60/pkgs/desktops/gnome-3/update.nix#L16
> 
> 
> now it will just have a list of commands to run.

Done.
