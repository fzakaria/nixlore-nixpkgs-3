From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: handle mips family properly
Date: Mon, 04 Nov 2019 04:08:47 +0000
Message-ID: <72727.rc341899894@nixpkgs.nixlore.dev>
In-Reply-To: <72727.rc341860140@nixpkgs.nixlore.dev>
References: <72727@nixpkgs.nixlore.dev> <72727.rc341860140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72727#discussion_r341899894
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -327,6 +327,7 @@ rec {
>          }
>        ];
>      };
> +    gnuabi64     = { abi = "64"; };

> This is just for mips right?

Yes.

> What is the abi = "64" for?

It will be passed to gcc configuration `--with-abi=` to specify (default) target abi.
I tested gcc and it seems necessary, or gcc will produce 32bit target by default, even though `mips64` is specified.

Well, I'm not sure if we should put this here, or manually specified in `crossSystem.platform.platform.gcc` when importing `<nixpkgs>` if needed.
