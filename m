From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nicotine-plus: init at 1.4.1
Date: Wed, 06 Feb 2019 20:38:35 +0000
Message-ID: <53717.rc254441614@nixpkgs.nixlore.dev>
In-Reply-To: <53717.patch.f6a708e4242d@nixpkgs.nixlore.dev>
References: <53717@nixpkgs.nixlore.dev> <53717.patch.f6a708e4242d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53717#discussion_r254441614
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
> @@ -1,16 +1,13 @@
> [...]
>  }:
>  
>  assert enableGeoIP -> python27Packages.GeoIP != null;
> -assert enableGeoIP -> geoip                  != null;
> -assert enableGeoIP -> geolite-legacy         != null;
>  
>  with stdenv.lib;
> +with lists;

You don't need this. `optional` is already exported from `stdenv.lib`
