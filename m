From: "kirikaza" <kirikaza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moolticute: init at 0.30.8
Date: Tue, 22 Jan 2019 05:52:15 +0000
Message-ID: <54090.rc249648366@nixpkgs.nixlore.dev>
In-Reply-To: <54090.rc249580880@nixpkgs.nixlore.dev>
References: <54090@nixpkgs.nixlore.dev> <54090.rc249580880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54090#discussion_r249648366
X-GitHub-Login: kirikaza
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

I want moolticute GUI app can be installed for user (`nix-env -i`) but the udev rules can't be per-user and they are installed into system (`/etc/nixos/`). That's why I've followed the approach for rfkill / rfkill_udev which have separate derivations. Is there another way to reach the goal? I guess separate output doesn't solve that.
