From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] service-wrapper: init at 16.04.0
Date: Tue, 15 Nov 2016 08:54:04 +0000
Message-ID: <20423.rc87970933@nixpkgs.nixlore.dev>
In-Reply-To: <20423.patch.18188947fa36@nixpkgs.nixlore.dev>
References: <20423@nixpkgs.nixlore.dev> <20423.patch.18188947fa36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20423#discussion_r87970933
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/service-wrapper/default.nix b/pkgs/os-specific/linux/service-wrapper/default.nix
> @@ -0,0 +1,280 @@
> +{ stdenv, fetchurl, systemd, coreutils,
> +  src ? null }:
> +
> +stdenv.mkDerivation rec {
> +  name = "service-wrapper-${version}";
> +  version = "16.04.0"; # Ajar to Ubuntu Release
> +
> +  inherit src;

Better would be to separate real `service-wrapper` to separate file and use it in src:

`src = ./service-wrapper.sh;`

You don't need to pass src as attribute because you can directly override derivation attributes (`lib.overrideDerivation`) later as you wish.
