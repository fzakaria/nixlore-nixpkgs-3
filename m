From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Mon, 12 Aug 2019 20:28:28 +0000
Message-ID: <66346.rc313113625@nixpkgs.nixlore.dev>
In-Reply-To: <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r313113625
X-GitHub-Login: rycee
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

I wonder if anybody actually use the concatenation feature here, seems you'd have to be very diligent with `mkBefore` and `mkAfter`.
