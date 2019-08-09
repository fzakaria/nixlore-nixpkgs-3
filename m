From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Fri, 09 Aug 2019 10:38:44 +0000
Message-ID: <66346.rc312423427@nixpkgs.nixlore.dev>
In-Reply-To: <66346.rc312342556@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.rc312342556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r312423427
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xss-lock.nix b/nixos/modules/programs/xss-lock.nix
> @@ -12,7 +12,7 @@ in
>      lockerCommand = mkOption {
>        default = "${pkgs.i3lock}/bin/i3lock";
>        example = literalExample ''''${pkgs.i3lock-fancy}/bin/i3lock-fancy'';
> -      type = types.string;
> +      type = types.str;

I guess it should be `separatedString " "` then
