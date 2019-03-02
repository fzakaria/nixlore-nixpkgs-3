From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.appindicator: 22 -> 23
Date: Sat, 02 Mar 2019 17:10:03 +0000
Message-ID: <56683.rc261834061@nixpkgs.nixlore.dev>
In-Reply-To: <56683.patch.d4451e4c96bb@nixpkgs.nixlore.dev>
References: <56683@nixpkgs.nixlore.dev> <56683.patch.d4451e4c96bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56683#discussion_r261834061
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/appindicator/default.nix b/pkgs/desktops/gnome-3/extensions/appindicator/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    name = "gnome-shell-extension-appindicator-${version}";
> -  version = "22";
> +  version = "23";

Per [this issue](https://github.com/ubuntu/gnome-shell-extension-appindicator/issues/161), version 23 is broken on gnome 3.30, and support for 3.30 has been dropped. We shouldn't make this change until gnome is upgraded to 3.32.
