From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xss-lock: improve locker options passing
Date: Sat, 11 May 2019 19:14:02 +0000
Message-ID: <61311.rc283108382@nixpkgs.nixlore.dev>
In-Reply-To: <61311.patch.775146165d01@nixpkgs.nixlore.dev>
References: <61311@nixpkgs.nixlore.dev> <61311.patch.775146165d01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61311#discussion_r283108382
X-GitHub-Login: turboMaCk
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

this is named `extraOptions` but there are no other options. I did this because of consistency with `xautolock` but it might make more sense to name it `options`. Some with more experience should decide.
