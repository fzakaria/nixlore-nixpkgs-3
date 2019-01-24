From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qgpgme: fix tests after 2019-01-06
Date: Thu, 24 Jan 2019 15:02:24 +0000
Message-ID: <53693.rc250640413@nixpkgs.nixlore.dev>
In-Reply-To: <53693.patch.96bfa255001f@nixpkgs.nixlore.dev>
References: <53693@nixpkgs.nixlore.dev> <53693.patch.96bfa255001f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53693#discussion_r250640413
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -31,6 +31,14 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ file pkgconfig gnupg autoreconfHook git texinfo ]
>    ++ lib.optionals pythonSupport [ python swig2 which ncurses ];
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-key-expiry.patch";
> +      url = "https://files.gnupg.net/file/data/fehgbjmataj5tc2pnfhj/PHID-FILE-aqck6l4elhw53tjanrie/file";

Am I missing a reason why no one actually changed this (it would e.g. cause a few rebuilds but IMO it would definitely make sense, not sure if everyone uses https://hydra.nixos.org)? If not I would suggest we use the URL from @volth (as the patch is more compact and this commit is from the master branch). If no one changes this and/or responds I'll change it in a couple of hours (before we forget about it and it causes some issues (cache misses, etc.)).
