From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdrop: 2018-11-13 -> 2019-10-04
Date: Tue, 25 Feb 2020 06:04:51 +0000
Message-ID: <72827.rc383674435@nixpkgs.nixlore.dev>
In-Reply-To: <72827.rc383023130@nixpkgs.nixlore.dev>
References: <72827@nixpkgs.nixlore.dev> <72827.rc383023130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72827#discussion_r383674435
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tdrop/default.nix b/pkgs/applications/misc/tdrop/default.nix
> @@ -1,24 +1,34 @@
> [...]
> +  postInstall = let
> +    binPath = lib.makeBinPath [
> +      xwininfo
> +      xdotool
> +      xprop
> +      gawk
> +      coreutils
> +      gnugrep

I mean that these programs are in the `stdenv`'s `$PATH` and in (probably) every user's `$PATH` - hence it shouldn't be necessary to pin them in your derivation just for the sake of making sure such an obvious dependency exists on the system. I suggest removing these 3 lines and hoping that within the lines of regular day-to-day usage, users won't complain.
