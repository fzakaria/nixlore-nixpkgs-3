From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Workaround for issue #44254 (Steam cannot connect to friends network)
Date: Sun, 23 Sep 2018 06:13:43 +0000
Message-ID: <44602.rc219689346@nixpkgs.nixlore.dev>
In-Reply-To: <44602.patch.f16eb864ba41@nixpkgs.nixlore.dev>
References: <44602@nixpkgs.nixlore.dev> <44602.patch.f16eb864ba41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44602#discussion_r219689346
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
> @@ -178,6 +178,12 @@ in buildFHSUserEnv rec {
>    '';
> 
>    profile = ''
> +    # Workaround for issue #44254 (Steam cannot connect to friends network)
> +    # https://github.com/NixOS/nixpkgs/issues/44254
> +    test -z ''${TZ+x} &&
> +    new_TZ="$(readlink -f /etc/localtime | grep -o '(?<=/zoneinfo/).*$' -P)" &&

The `-P` argument to `grep` could go just after `grep` like `grep -P -o '...'`, that would likely make reading the code easier (as one would know that they are reading a PCRE regex before actually reading it)
