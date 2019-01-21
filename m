From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moolticute: init at 0.30.8
Date: Mon, 21 Jan 2019 21:17:03 +0000
Message-ID: <54090.rc249580880@nixpkgs.nixlore.dev>
In-Reply-To: <54090@nixpkgs.nixlore.dev>
References: <54090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54090#discussion_r249580880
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

Actually, I see this is same source as above. Why separate derivation then? Can't you install `$out/lib/udev/rules.d/50-mooltipass.rules` in moolticute `derivation`?

If it is really needed to have them separated, make separate output `udev` and install rules there.
