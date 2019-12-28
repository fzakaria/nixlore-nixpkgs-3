From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix services.xserver.extraLayouts under GNOME 3
Date: Sat, 28 Dec 2019 00:19:34 +0000
Message-ID: <76591.rc361765100@nixpkgs.nixlore.dev>
In-Reply-To: <76591.patch.729bd0ba584b@nixpkgs.nixlore.dev>
References: <76591@nixpkgs.nixlore.dev> <76591.patch.729bd0ba584b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76591#discussion_r361765100
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-desktop/default.nix b/pkgs/desktops/gnome-3/core/gnome-desktop/default.nix
> @@ -30,6 +30,13 @@ stdenv.mkDerivation rec {
>        bubblewrap_bin = "${bubblewrap}/bin/bwrap";
>        inherit (builtins) storeDir;
>      })
> +
> +    # NOTE: probably redundant from 3.36 on.

Please also add an explanation comment. The 3.36 info can be shortened.
