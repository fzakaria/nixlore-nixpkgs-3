From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: Added extraEmulators option to chroot env.
Date: Fri, 02 Jun 2017 17:00:39 +0000
Message-ID: <26190.rc119905013@nixpkgs.nixlore.dev>
In-Reply-To: <26190.patch.2b99251aaad2@nixpkgs.nixlore.dev>
References: <26190@nixpkgs.nixlore.dev> <26190.patch.2b99251aaad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26190#discussion_r119905013
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
> @@ -2,6 +2,7 @@
>  , steam-runtime, steam-runtime-i686 ? null
>  , withJava ? false
>  , withPrimus ? false
> +, extraPkgs ? [ ] # extra packages to add to targetPkgs and multiPkgs

Please make this a function:

`extraPkgs ? pkgs: []`

Also, they actually would be added only to `targetPkgs`.
