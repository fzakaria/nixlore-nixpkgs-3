From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Thu, 13 Sep 2018 18:07:28 +0000
Message-ID: <45950.rc217482070@nixpkgs.nixlore.dev>
In-Reply-To: <45950.rc217475368@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev> <45950.rc217475368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#discussion_r217482070
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-shell/default.nix b/pkgs/desktops/gnome-3/core/gnome-shell/default.nix
> @@ -13,16 +13,13 @@ let
> [...]
>    src = fetchurl {
>      url = "mirror://gnome/sources/gnome-shell/${gnome3.versionBranch version}/${name}.tar.xz";
> -    sha256 = "0xm2a8inj2zkrpgkhy69rbqh44q62gpwm4javzbvvvgx0srza90w";
> +    sha256 = "0fgjy5z3cmnsh62rjgy24ppws1g39n9kis7x9s28acfdb1r2j7k2";
>    };
>  
> -  # Needed to find /etc/NetworkManager/VPN
> -  mesonFlags = [ "--sysconfdir=/etc" ];

Left something in the commit message, but should've marked it as squash. The relevant bit I guess:
> The flag should no longer be needed for networkmanager detection as the code
from 3.22 is no longer there (js/ui/components/networkAgent.js:768 @3.22.0).
