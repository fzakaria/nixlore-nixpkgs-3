From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Gnome shell 3.36.1
Date: Thu, 09 Apr 2020 18:46:24 +0000
Message-ID: <84792.rc406406093@nixpkgs.nixlore.dev>
In-Reply-To: <84792.rc406087718@nixpkgs.nixlore.dev>
References: <84792@nixpkgs.nixlore.dev> <84792.rc406087718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84792#discussion_r406406093
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-shell/default.nix b/pkgs/desktops/gnome-3/core/gnome-shell/default.nix
> @@ -48,51 +50,19 @@ in stdenv.mkDerivation rec {
> [...]
> -
> -    # Fix Telepathy chat integration.
> -    # https://gitlab.gnome.org/GNOME/gnome-shell/issues/2449
> -    (fetchpatch {
> -      url = "https://gitlab.gnome.org/GNOME/gnome-shell/commit/766288eec1bd3bd50dfc4ddf410c2b507187e603.patch";
> -      sha256 = "Cp6xLohCM0gmMxtyYjSukS2oV60Khmxf4iQd9EDAlIc=";
> -    })
> +    ./fix-bash-completion.patch

I did it here https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/1195
