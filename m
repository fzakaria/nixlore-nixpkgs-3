From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcanberra: fix crashes with wayland
Date: Sat, 25 May 2019 18:16:50 +0000
Message-ID: <62031.rc287571139@nixpkgs.nixlore.dev>
In-Reply-To: <62031.rc287556382@nixpkgs.nixlore.dev>
References: <62031@nixpkgs.nixlore.dev> <62031.rc287556382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62031#discussion_r287571139
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcanberra/default.nix b/pkgs/development/libraries/libcanberra/default.nix
> @@ -23,7 +23,9 @@ stdenv.mkDerivation rec {
>    configureFlags = [ "--disable-oss" ];
>  
>    patchFlags = "-p0";
> -  patches = stdenv.lib.optional stdenv.isDarwin
> +  patches = [
> +    ./gtk_dont_assume_x11.patch

The other patch requires -p0. I doubt it's possible to set this option per-patch, so I will leave the content as it is and add the link to the commit description.
