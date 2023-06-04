From: "HeySora" <HeySora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Sun, 04 Jun 2023 19:54:12 +0000
Message-ID: <47932.c1575690996@nixpkgs.nixlore.dev>
In-Reply-To: <47932@nixpkgs.nixlore.dev>
References: <47932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47932#issuecomment-1575690996
X-GitHub-Login: HeySora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding driSupport32Bit fixed it for me :/
> 
> Everyone's saying this is mentioned in the wiki, I can find no mention of driSupport32Bit in either https://nixos.wiki/wiki/Steam nor https://nixos.org/nixpkgs/manual/#sec-steam-play . Even if it was mentioned, why isn't driSupport32Bit part of the config for steam?

@makoConstruct That's because `driSupport32Bit` is enabled if you actually do `programs.steam.enable = true;` instead of simply adding steam to your list of packages

https://github.com/NixOS/nixpkgs/blob/b866d85d5cd2d3f518a00a154513f520180cc3d5/nixos/modules/programs/steam.nix#L111-L116
