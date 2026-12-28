From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: open-webui 0.14.1
Date: Mon, 28 Dec 2026 18:08:31 +0000
Message-ID: <607338.c8159621661@nixpkgs.nixlore.dev>
In-Reply-To: <607338@nixpkgs.nixlore.dev>
References: <607338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607338#issuecomment-8159621661
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no idea , how to find the the specific commit , I am pulling it from unstable .
> 
> ```
> Base : 26.11 , Package pulling from nix-unstable
> unstablePkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz")  .... 
> [...]
>          /nix/store/n4vmdapcbsb70fblhv5mz86sq28y8zk7-nixos-system-Malc-nixos-26.11.3765.6aa7b2cef3e5
> ```

I see the git commit there, at the end of that store path: 6aa7b2cef3e53e8098d6f01a7dc8f54b350f4957.

Do you have any overlays or something? Because `NIXPKGS_ALLOW_UNFREE=1 nix-build -A open-webui` succeeds on my NixOS x68-64_linux system at that commit.
