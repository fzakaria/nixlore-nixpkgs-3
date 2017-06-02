From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: Added extraEmulators option to chroot env.
Date: Fri, 02 Jun 2017 17:01:14 +0000
Message-ID: <26190.rc119905156@nixpkgs.nixlore.dev>
In-Reply-To: <26190.patch.2b99251aaad2@nixpkgs.nixlore.dev>
References: <26190@nixpkgs.nixlore.dev> <26190.patch.2b99251aaad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26190#discussion_r119905156
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
> @@ -37,7 +38,8 @@ let
>        # Zoneinfo
>        etc-zoneinfo
>      ] ++ lib.optional withJava jdk
> -      ++ lib.optional withPrimus primus2;
> +      ++ lib.optional withPrimus primus2
> +      ++ extraPkgs;

And here pass `pkgs` to the function: `extraPkgs pkgs`.

This way you will use the same package set `buildFHSEnv` passes to the function above.
