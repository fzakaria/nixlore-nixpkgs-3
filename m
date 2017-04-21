From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Fri, 21 Apr 2017 10:28:19 +0000
Message-ID: <25057.c296155467@nixpkgs.nixlore.dev>
In-Reply-To: <25057@nixpkgs.nixlore.dev>
References: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-296155467
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @domenkozar,

I'm just trying now with changing `buildCommand` to `buildCommandPath` as I found references of one of your PR's adding a check for this in setup.sh - https://github.com/NixOS/nixpkgs/pull/15803/files

So I commented out the previous passAsFile line and changed buildCommand to buildCommandPath here: https://github.com/4levels/nixpkgs-channels/blob/nixos-16.09/nixos/modules/system/activation/top-level.nix#L108

I did another `nix-collect-garbage -d` but after rebuilding all derivations, this fails again with the exact same error..

Thanks again..
