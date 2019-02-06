From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nicotine-plus: init at 1.4.1
Date: Wed, 06 Feb 2019 20:41:20 +0000
Message-ID: <53717.rc254442494@nixpkgs.nixlore.dev>
In-Reply-To: <53717.patch.f6a708e4242d@nixpkgs.nixlore.dev>
References: <53717@nixpkgs.nixlore.dev> <53717.patch.f6a708e4242d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53717#discussion_r254442494
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
> @@ -0,0 +1,52 @@
> +{ stdenv, fetchFromGitHub, python27Packages, lib
> +, geoip
> +# Nicotine+ supports a country code blocker. This requires a (GPL'ed) library called GeoIP.
> +, enableGeoIP ? true

If you don't use and test this option yourself consider removing it.
