From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Mon, 12 Aug 2019 21:53:27 +0000
Message-ID: <66346.rc313145287@nixpkgs.nixlore.dev>
In-Reply-To: <66346.rc313113625@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.rc313113625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r313145287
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
> +      type = types.separatedString " ";

For most CLI's it does make sense to be able to pass multiple `--flags` and such and often they're not ordered either, so I think this makes sense to use
