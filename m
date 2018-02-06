From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: add libcxx to default LDFLAGS and CPPFLAGS on Darwin
Date: Tue, 06 Feb 2018 08:59:51 +0000
Message-ID: <34651.rc166223669@nixpkgs.nixlore.dev>
In-Reply-To: <34651.patch.f4a031c63f36@nixpkgs.nixlore.dev>
References: <34651@nixpkgs.nixlore.dev> <34651.patch.f4a031c63f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34651#discussion_r166223669
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -61,6 +61,12 @@ stdenv.mkDerivation rec {
>      echo >>etc/Renviron.in "TZDIR=${tzdata}/share/zoneinfo"
>    '';
>  
> +  postBuild = stdenv.lib.optionalString stdenv.isDarwin ''
> +    sed -i etc/Makeconf \

Does R not have some `configure` flag that allows us to configure those paths? Messing with the internals of the build state feels somewhat fragile.
