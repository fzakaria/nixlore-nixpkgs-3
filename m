From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qgpgme: fix tests after 2019-01-06
Date: Thu, 24 Jan 2019 16:26:03 +0000
Message-ID: <53693.rc250678934@nixpkgs.nixlore.dev>
In-Reply-To: <53693.patch.96bfa255001f@nixpkgs.nixlore.dev>
References: <53693@nixpkgs.nixlore.dev> <53693.patch.96bfa255001f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53693#discussion_r250678934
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

Ok, thanks for the quick response, I've updated the URL in 399761ea0a9cf1f32556e5cf55e613d319761a45.
