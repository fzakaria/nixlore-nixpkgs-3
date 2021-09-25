From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Sat, 25 Sep 2021 18:41:24 +0000
Message-ID: <59999.rc716083277@nixpkgs.nixlore.dev>
In-Reply-To: <59999.rc716070451@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.rc716070451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r716083277
X-GitHub-Login: bb010g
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

Yes, but I figured upstream submissions could be figured out after our SWT was up-to-date first. I don't think 4.5 is still maintained. My original idea was to upgrade SWT after this was merged first, to keep each PR easier to follow.
