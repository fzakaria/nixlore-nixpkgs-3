From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gccemacs packaging
Date: Wed, 15 Jul 2020 23:06:47 +0000
Message-ID: <87400.c659059756@nixpkgs.nixlore.dev>
In-Reply-To: <87400@nixpkgs.nixlore.dev>
References: <87400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87400#issuecomment-659059756
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that libgccjit in is unstable, one issue is for those of us not using nix to manage our emacs packages. I use doom and straight.el; gccemacs seems to require the following in LIBRARY_PATH in order to compile any packages:
> 
> ```
> pkgs.lib.getLib pkgs.stdenv.cc + /lib
> pkgs.lib.getLib pkgs.stdenv.glibc + /lib
> pkgs.lib.getLib pkgs.libgccjit + /lib/gcc/x86_64-unknown-linux-gnu/9.3.0
> ```
> 
> we could wrap emacs, but as @adisbladis mentioned via IRC this has the negative side effect of polluting the LIBRARY_PATH of any application launched by emacs.

Is it not possible to put it in the RPATH of emacs?
