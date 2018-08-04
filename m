From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various elementary necessaries
Date: Sat, 04 Aug 2018 21:52:41 +0000
Message-ID: <44471.rc207720494@nixpkgs.nixlore.dev>
In-Reply-To: <44471.rc207720411@nixpkgs.nixlore.dev>
References: <44471@nixpkgs.nixlore.dev> <44471.rc207720411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44471#discussion_r207720494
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

Actually, I do not see the clutter requirement. `libmutter-2` requires `mutter-clutter-2` and `x11`. `mutter-clutter-2` requires `mutter-cogl-2` and `xtst` (among others), but `rg clutter $(nix-build -A gnome3.mutter)/lib/pkgconfig/` leaves me empty handed.
