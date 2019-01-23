From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] create_ap: init at 0.4.6
Date: Wed, 23 Jan 2019 21:20:53 +0000
Message-ID: <54000.rc250376537@nixpkgs.nixlore.dev>
In-Reply-To: <54000.patch.53a238770d9c@nixpkgs.nixlore.dev>
References: <54000@nixpkgs.nixlore.dev> <54000.patch.53a238770d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54000#discussion_r250376537
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/create_ap.nix b/nixos/modules/services/networking/create_ap.nix
> @@ -0,0 +1,141 @@
> [...]
> +    passphrase = mkOption {
> +      default = "12345678";
> +      description = ''
> +        Passphrase to use for access point.
> +      '';
> +    };
> +
> +    gateway = mkOption {

You need to set proper types with `type = ...` for all of these options.
