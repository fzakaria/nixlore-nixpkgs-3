From: "kirikaza" <kirikaza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moolticute: init at 0.30.8
Date: Tue, 22 Jan 2019 07:07:13 +0000
Message-ID: <54090.rc249660685@nixpkgs.nixlore.dev>
In-Reply-To: <54090.rc249580880@nixpkgs.nixlore.dev>
References: <54090@nixpkgs.nixlore.dev> <54090.rc249580880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54090#discussion_r249660685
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

Surely, unused udev rules in user Nix profile are ok. The problem I tried to solve is how to _install_ udev rules into the system if moolticute GUI app is in user Nix profile. My solution is to add `services.udev.packages = [ moolticute_udev ]` to `/etc/nixos/configuration.nix`. So the separate moolticute_udev doesn't depend on Qt and other GUI stuff not related with udev rules.
