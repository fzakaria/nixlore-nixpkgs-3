From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Remove bison2
Date: Mon, 06 Jan 2020 23:01:44 +0000
Message-ID: <77051.rc363524028@nixpkgs.nixlore.dev>
In-Reply-To: <77051.rc363434160@nixpkgs.nixlore.dev>
References: <77051@nixpkgs.nixlore.dev> <77051.rc363434160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77051#discussion_r363524028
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
> +      url = "https://raw.githubusercontent.com/pld-linux/libgnomeprint/54c0f9c3675b86c53f6d77a5bc526ce9ef0e38cd/bison3.patch";

It is redirected to githubusercontent.com from the URL I suggested previously https://github.com/NixOS/nixpkgs/pull/77051#discussion_r363266798

`fetchpatch` is preferred over including the patch into repo, as long as the URL is stable and the patch applies because patches bloat the repo and are often left behind when not needed anymore.
