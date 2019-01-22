From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moolticute: init at 0.30.8
Date: Tue, 22 Jan 2019 06:41:26 +0000
Message-ID: <54090.rc249656129@nixpkgs.nixlore.dev>
In-Reply-To: <54090.rc249580880@nixpkgs.nixlore.dev>
References: <54090@nixpkgs.nixlore.dev> <54090.rc249580880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54090#discussion_r249656129
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/moolticute/udev.nix b/pkgs/applications/misc/moolticute/udev.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "moolticute-udev-${version}";
> +  version = "0.30.8";
> +
> +  src = fetchurl {
> +    url = "https://github.com/mooltipass/moolticute/archive/v${version}.tar.gz";

There is no problem to have udev rules installed into user Nix profile. What is the problem with that? They are not used, but don't harm also.
