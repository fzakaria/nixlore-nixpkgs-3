From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Cross compilation fixes (march 2020)
Date: Sun, 08 Mar 2020 11:35:45 +0000
Message-ID: <81858.rc389360554@nixpkgs.nixlore.dev>
In-Reply-To: <81858.patch.e9c2957c1465@nixpkgs.nixlore.dev>
References: <81858@nixpkgs.nixlore.dev> <81858.patch.e9c2957c1465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81858#discussion_r389360554
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
> @@ -22,7 +22,7 @@ in stdenv.mkDerivation rec {
>    outputs = [ "bin" "dev" "out" ] ++ optional (!stdenv.isDarwin) "devdoc";
>  
>    nativeBuildInputs = [
> -    meson ninja
> +    meson ninja glib

Possibly glib-mkenums?


```suggestion
    meson ninja
    glib # for glib-mkenum
```
