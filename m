From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcanberra: fix crashes with wayland
Date: Sat, 25 May 2019 08:57:05 +0000
Message-ID: <62031.rc287556382@nixpkgs.nixlore.dev>
In-Reply-To: <62031.patch.308b28263265@nixpkgs.nixlore.dev>
References: <62031@nixpkgs.nixlore.dev> <62031.patch.308b28263265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62031#discussion_r287556382
X-GitHub-Login: Mic92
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

Did you had to modify this patch in order to apply it?
If yes, please include the link to the commit in a comment above: http://git.0pointer.net/libcanberra.git/patch/?id=c0620e432650e81062c1967cc669829dbd29b310
Otherwise please use `fetchpatch { url = "http://git.0pointer.net/libcanberra.git/patch/?id=c0620e432650e81062c1967cc669829dbd29b310"; sha256 = "..."; }`
