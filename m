From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: add option to configure S/MIME and GnuPG
Date: Wed, 15 Nov 2017 08:35:43 +0000
Message-ID: <31207.rc151060975@nixpkgs.nixlore.dev>
In-Reply-To: <31207.patch.3daaf09c9efb@nixpkgs.nixlore.dev>
References: <31207@nixpkgs.nixlore.dev> <31207.patch.3daaf09c9efb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31207#discussion_r151060975
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mutt/default.nix b/pkgs/applications/networking/mailreaders/mutt/default.nix
> @@ -29,9 +34,10 @@ stdenv.mkDerivation rec {
>      sha256 = "1c8vv4anl555a03pbnwf8wnf0d8pcnd4p35y3q8f5ikkcflq76vl";
>    };
>  
> -  patchPhase = optionalString (openssl != null) ''
> -    sed -i 's#/usr/bin/openssl#${openssl}/bin/openssl#' smime_keys.pl
> -  '';
> +  patches = optional smimeSupport (fetchpatch {
> +    url    = "https://sources.debian.net/src/mutt/1.7.2-1/debian/patches/misc/smime.rc.patch";

This patch works with our version of mutt?
