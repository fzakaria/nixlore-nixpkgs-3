From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Fri, 06 Sep 2019 17:36:54 +0000
Message-ID: <57123.rc321838682@nixpkgs.nixlore.dev>
In-Reply-To: <57123.patch.db773249693e@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev> <57123.patch.db773249693e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#discussion_r321838682
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -41,45 +41,59 @@
> [...]
>      // args.localSystem);
>  
>    crossSystem = if crossSystem0 == null then localSystem
>                  else lib.systems.elaborate crossSystem0;
>  
> +  # Massage e into a NixOS module.
> +  # We need all this stuff only because we want to support unknown options,
> +  # without them this can be simplified a lot.

I think this should also indicate how unknown options are not something to stay, which can justify this hacky implementation.
