From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Mon, 12 Aug 2019 21:13:40 +0000
Message-ID: <66346.rc313131244@nixpkgs.nixlore.dev>
In-Reply-To: <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r313131244
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/surf-display.nix b/nixos/modules/services/x11/desktop-managers/surf-display.nix
> @@ -69,15 +69,15 @@ in {
>        };
>  
>        screensaverSettings = mkOption {
> -        type = types.string;
> +        type = types.str;

I think this could be `separatedString " "` since its simply passed on as [command line options to xset](https://code.it-zukunft-schule.de/cgit/surf-display/tree/bin/surf-display?id=972d6c4b7c4503dbb63fa6c92cdc24d1e32064a4#n182).
