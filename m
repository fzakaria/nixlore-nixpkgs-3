From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 08 Jan 2019 04:04:59 +0000
Message-ID: <53599.c452168510@nixpkgs.nixlore.dev>
In-Reply-To: <53599@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#issuecomment-452168510
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just did a quick experiment and by adding enableParallelBuilding = true; to hello, the build flags changed from
>
> `build flags: SHELL=/nix/store/gayzik3jx16rpc64czk5cy5s953431s6-bash-4.4-p23/bin/bash`
>
>to
>
>`build flags: -j4 -l4 SHELL=/nix/store/gayzik3jx16rpc64czk5cy5s953431s6-bash-4.4-p23/bin/bash`
>
> which is pretty much what I'm going for.

Actually I think that's all it does https://github.com/NixOS/nixpkgs/blob/e39ff06b16324025ecfe50e70b890e2286ff4338/pkgs/stdenv/generic/setup.sh#L1021

Though I'm only seeing like  17 occurrences of this being enabled for python-modules.
So it's not widely considered as being useful.

Btw, currently a dependent of `poetry` is broken `pyrsistent`.
Here's a log from [hydra](https://nix-cache.s3.amazonaws.com/log/2y57fcfp9b3pd7mk73lpcd57c3av3mm2-python3.7-pyrsistent-0.14.6.drv), this can be fixed here.
