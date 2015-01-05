From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS base images seem awfully big
Date: Mon, 05 Jan 2015 07:48:23 +0000
Message-ID: <5581.c68677061@nixpkgs.nixlore.dev>
In-Reply-To: <5581@nixpkgs.nixlore.dev>
References: <5581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5581#issuecomment-68677061
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are currently almost no optimizations (Besides trying to keep the package set minimal). 

What you can disable:
- all hardware switch
- vim
- spidermonkey (probably compiled for javascript support in elinks or w3m)
- python (non-uefi)

You could go one step further and remove all `$out/include`, `$out/share` directories and see if they are needed at all.

See `nixos/modules/profiles/base.nix`
