From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryus-sasl: cleanup, fix w/musl (although not at all musl-specific)
Date: Sun, 23 Sep 2018 18:26:35 +0000
Message-ID: <47129.rc219707205@nixpkgs.nixlore.dev>
In-Reply-To: <47129.rc219662397@nixpkgs.nixlore.dev>
References: <47129@nixpkgs.nixlore.dev> <47129.rc219662397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47129#discussion_r219707205
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cyrus-sasl/default.nix b/pkgs/development/libraries/cyrus-sasl/default.nix
> @@ -36,15 +36,15 @@ stdenv.mkDerivation rec {
> [...]
> -    configureFlagsArray=( --with-plugindir=$out/lib/sasl2
> -                          --with-saslauthd=/run/saslauthd
> -                          --enable-login
> -                        )
> -  '';
> +  # Avoid triggering regenerating using broken autoconf/libtool bits.
> +  # (many distributions carry patches to remove/replace, but this works for now)
> +  dontUpdateAutotoolsGnuConfigScripts = true;

I don't think it will work on any platform, it's just that only musl and aarch64 (IIRC) automatically attempt to do this for all packages.  And it seems better to ensure it doesn't happen than hope the boolean expression here is always up-to-date with the list of platforms that add the auto-update-config-guess setup hook...?
