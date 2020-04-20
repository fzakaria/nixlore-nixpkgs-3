From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sogo: init at 4.3.2
Date: Mon, 20 Apr 2020 14:18:10 +0000
Message-ID: <79175.rc411415875@nixpkgs.nixlore.dev>
In-Reply-To: <79175.rc411090811@nixpkgs.nixlore.dev>
References: <79175@nixpkgs.nixlore.dev> <79175.rc411090811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79175#discussion_r411415875
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sope/default.nix b/pkgs/development/libraries/sope/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  postPatch = ''
> +    # Exclude NIX_ variables
> +    sed -i 's/grep GNUSTEP_/grep ^GNUSTEP_/g' configure
> +  '';
> +
> +  preConfigure = ''
> +    export DESTDIR="$out"

It tries to write to `/nix/store/3xg01mz9xfyi9y6y9lyn8rapnqxwm86j-gnustep-make-2.7.0/` (or rather `pkgs.gnustep-make`, which is why we do this whole dance of setting this here and moving it afterwards.
