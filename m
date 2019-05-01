From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gstreamer-1.16.0
Date: Wed, 01 May 2019 22:16:46 +0000
Message-ID: <54398.rc280236171@nixpkgs.nixlore.dev>
In-Reply-To: <54398.rc280140224@nixpkgs.nixlore.dev>
References: <54398@nixpkgs.nixlore.dev> <54398.rc280140224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54398#discussion_r280236171
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
> @@ -22,28 +27,55 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  # On Darwin, we currently use autoconf, on all other systems Meson
> +  # TODO Switch to Meson on Darwin as well
> +
>    # TODO How to pass these to Meson?
> -  configureFlags = [
> +  configureFlags = lib.optionals stdenv.isDarwin [
>      "--enable-x11=${if enableX11 then "yes" else "no"}"

I'll leave the autoconf stuff unmodified for now, as my ability to test on OSX is very limited.
