From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Workaround for issue #44254 (Steam cannot connect to friends network)
Date: Sun, 23 Sep 2018 12:11:15 +0000
Message-ID: <44602.rc219697143@nixpkgs.nixlore.dev>
In-Reply-To: <44602.patch.f16eb864ba41@nixpkgs.nixlore.dev>
References: <44602@nixpkgs.nixlore.dev> <44602.patch.f16eb864ba41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44602#discussion_r219697143
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
> @@ -178,6 +178,14 @@ in buildFHSUserEnv rec {
>    '';
>  
>    profile = ''
> +    # Workaround for issue #44254 (Steam cannot connect to friends network)
> +    # https://github.com/NixOS/nixpkgs/issues/44254
> +    test -z ''${TZ+x} &&

Please make this a proper if statement, the `&&` trickiness is a bit confusing.
