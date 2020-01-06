From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Remove bison2
Date: Mon, 06 Jan 2020 12:02:00 +0000
Message-ID: <77051.rc363266514@nixpkgs.nixlore.dev>
In-Reply-To: <77051.patch.e2717ad9b7ed@nixpkgs.nixlore.dev>
References: <77051@nixpkgs.nixlore.dev> <77051.patch.e2717ad9b7ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77051#discussion_r363266514
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/platform/libgnomeprint/default.nix b/pkgs/desktops/gnome-2/platform/libgnomeprint/default.nix
> @@ -9,10 +9,16 @@ stdenv.mkDerivation rec {
>      sha256 = "1034ec8651051f84d2424e7a1da61c530422cc20ce5b2d9e107e1e46778d9691";
>    };
>  
> -  patches = [ ./bug653388.patch ];
> +  patches = [
> +    ./bug653388.patch
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/pld-linux/libgnomeprint/master/bison3.patch";

This should be pinned in case the file is updates:

```suggestion
      url = "https://github.com/pld-linux/libgnomeprint/raw/54c0f9c3675b86c53f6d77a5bc526ce9ef0e38cd/bison3.patch";
```
