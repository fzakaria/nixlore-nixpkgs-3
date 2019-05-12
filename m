From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xss-lock: improve locker options passing
Date: Sun, 12 May 2019 01:24:57 +0000
Message-ID: <61311.rc283116154@nixpkgs.nixlore.dev>
In-Reply-To: <61311.rc283108382@nixpkgs.nixlore.dev>
References: <61311@nixpkgs.nixlore.dev> <61311.rc283108382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61311#discussion_r283116154
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xss-lock.nix b/nixos/modules/programs/xss-lock.nix
> @@ -8,20 +8,37 @@ in
> [...]
>      lockerCommand = mkOption {
>        default = "${pkgs.i3lock}/bin/i3lock";
>        example = literalExample ''''${pkgs.i3lock-fancy}/bin/i3lock-fancy'';
>        type = types.string;
>        description = "Locker to be used with xsslock";
>      };
> +
> +    extraOptions = mkOption {

`extraOptions` is usually used when adding some special service options in the verbatim config format for the software itself (in this case CLI args). The default and most important option is `lockerCommand`, so it's perfectly fine to specify all the remaining options using `extraOptions`. :+1:
