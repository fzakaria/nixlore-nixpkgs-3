From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Firefox 57.0.4 -> 58.0.1
Date: Wed, 31 Jan 2018 13:17:48 +0000
Message-ID: <34436.rc165047960@nixpkgs.nixlore.dev>
In-Reply-To: <34436.patch.495e2b0343e2@nixpkgs.nixlore.dev>
References: <34436@nixpkgs.nixlore.dev> <34436.patch.495e2b0343e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34436#discussion_r165047960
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

sure you can just use /tmp here (looking at non-sandboxed builds)? I'd suggest using `mktemp -d` to be on the safe side
