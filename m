From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Sun, 26 Sep 2021 14:06:24 +0000
Message-ID: <59999.rc716209417@nixpkgs.nixlore.dev>
In-Reply-To: <59999.rc716070451@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.rc716070451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r716209417
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/swt/default.nix b/pkgs/development/libraries/java/swt/default.nix
> @@ -49,37 +63,84 @@ in stdenv.mkDerivation rec {
> [...]
> +  patches = [ ./awt-libs.patch ./gtk-libs.patch ];
> +
> +  prePatch = ''
> +    # clear whitespace from makefiles (since we match on EOL later)
> +    sed -i 's/ \+$//' ./*.mak
> +  '';
> +
> +  postPatch = let makefile-sed = builtins.toFile "swt-makefile.sed" (''

I tried to update SWT once..

https://github.com/NixOS/nixpkgs/pull/75609
