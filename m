From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkt: run api service and make socket activatable
Date: Wed, 16 May 2018 15:13:11 +0000
Message-ID: <40534.rc188663713@nixpkgs.nixlore.dev>
In-Reply-To: <40534.rc188211646@nixpkgs.nixlore.dev>
References: <40534@nixpkgs.nixlore.dev> <40534.rc188211646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40534#discussion_r188663713
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/rkt.nix b/nixos/modules/virtualisation/rkt.nix
> @@ -39,26 +47,97 @@ in
> [...]
> +          SocketUser = "root";
> +          SocketGroup = "root";
> +          RemoveOnStop = true;
> +        };
>        };
>      };
>  
> +    systemd.tmpfiles.rules = [

Files that are simply part of the package distribution aren't added - so we need to add it to ```/etc/tmpfiles.d``` like it's done here or alternatively ```builtins.readFile```. In any case, there is no need to re-invent the wheel so I will adjust this to use the file distributes with upstream. We could it it similarly for the units.
