From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List-generations and rollback to any configuration
Date: Fri, 20 May 2022 03:36:01 +0000
Message-ID: <24374.c1132423877@nixpkgs.nixlore.dev>
In-Reply-To: <24374@nixpkgs.nixlore.dev>
References: <24374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24374#issuecomment-1132423877
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to work :) If you don't want to fiddle with your core system, you could use this for now:
> 
> ```shell
> sudo nix-env --switch-generation 12345 -p /nix/var/nix/profiles/system
> sudo /nix/var/nix/profiles/system/bin/switch-to-configuration switch
> ```
> 
> (Replace the `12345` with the generation you want)

Also to list generations.

    sudo nix-env --list-generations -p /nix/var/nix/profiles/system

Thank you. This fix works with a headless system. Until this is implemented officially, I will have to put these commands in a script.
