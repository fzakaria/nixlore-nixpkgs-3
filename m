From: "kirikaza" <kirikaza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moolticute: init at 0.30.8
Date: Sun, 10 Feb 2019 13:07:06 +0000
Message-ID: <54090.rc255336867@nixpkgs.nixlore.dev>
In-Reply-To: <54090.rc249580880@nixpkgs.nixlore.dev>
References: <54090@nixpkgs.nixlore.dev> <54090.rc249580880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54090#discussion_r255336867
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

I tried to split outputs. The problems is `nix-build -A moolticute.udev` fetches all the dependencies and builds binaries (although doesn't install them). That's why `udev.nix` doesn't specify libusb1, qmake, etc. and why it has a line `dontBuild = true`. Is it possible to specify different dependencies for multiple outputs? and to disable build step for one of them? I haven't found an answer in nixkpgs' manual.
