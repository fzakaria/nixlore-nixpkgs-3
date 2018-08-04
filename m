From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various elementary necessaries
Date: Sat, 04 Aug 2018 21:58:42 +0000
Message-ID: <44471.rc207720579@nixpkgs.nixlore.dev>
In-Reply-To: <44471.rc207720411@nixpkgs.nixlore.dev>
References: <44471@nixpkgs.nixlore.dev> <44471.rc207720411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44471#discussion_r207720579
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/mutter/default.nix b/pkgs/desktops/gnome-3/core/mutter/default.nix
> @@ -30,15 +30,15 @@ stdenv.mkDerivation rec {
>    ];
>  
>    propagatedBuildInputs = [
> -    # required for pkgconfig to detect mutter-clutter
> -    libXtst
> +    libXtst # required for pkgconfig to detect mutter-clutter
> +    clutter

I would try dropping 76fa11b and adding clutter directly to gala. From nix point of view, it should be the same.
