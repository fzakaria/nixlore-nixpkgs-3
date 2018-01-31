From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Firefox 57.0.4 -> 58.0.1
Date: Wed, 31 Jan 2018 13:22:09 +0000
Message-ID: <34436.rc165048993@nixpkgs.nixlore.dev>
In-Reply-To: <34436.rc165047960@nixpkgs.nixlore.dev>
References: <34436@nixpkgs.nixlore.dev> <34436.rc165047960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34436#discussion_r165048993
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -88,8 +88,18 @@ stdenv.mkDerivation (rec {
> [...]
> +    cat >.mozconfig <<END_MOZCONFIG
> +    ${lib.concatStringsSep "\n" (map (flag: "ac_add_options ${flag}") configureFlags)}
> +    END_MOZCONFIG
> +  '' + lib.optionalString googleAPISupport ''
> +    # Google API key used by Chromium and Firefox.
> +    # Note: These are for NixOS/nixpkgs use ONLY. For your own distribution,
> +    # please get your own set of keys.
> +    echo "AIzaSyDGi15Zwl11UNe6Y-5XW_upsfyw31qwZPI" >/tmp/ga

Seems like you can use [$TMPDIR](https://nixos.org/nix/manual/#sec-common-env)
