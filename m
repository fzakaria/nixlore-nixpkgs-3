From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redshift: rework to use config file
Date: Tue, 27 Nov 2018 18:53:16 +0000
Message-ID: <50979.rc236799665@nixpkgs.nixlore.dev>
In-Reply-To: <50979.rc236078630@nixpkgs.nixlore.dev>
References: <50979@nixpkgs.nixlore.dev> <50979.rc236078630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50979#discussion_r236799665
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -93,52 +34,59 @@ in {
> [...]
> -        message = "Latitude and longitude must be provided together, and with provider set to null.";
> -      }
> -    ];
> +    assertions =
> +      with lib; let
> +        allThe = x: !(any (map isNull x));
> +        no = x: all (map isNull x);
> +        oneOf = xs: (count id xs) == 1;

Now that the method of inspection is determined, I've renamed the first two functions; and inlined the last one.
