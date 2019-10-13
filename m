From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightdm: hardcode path to plymouth
Date: Sun, 13 Oct 2019 00:56:07 +0000
Message-ID: <71064.rc334258298@nixpkgs.nixlore.dev>
In-Reply-To: <71064.rc334258122@nixpkgs.nixlore.dev>
References: <71064@nixpkgs.nixlore.dev> <71064.rc334258122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71064#discussion_r334258298
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm/default.nix b/pkgs/applications/display-managers/lightdm/default.nix
> @@ -78,6 +110,10 @@ stdenv.mkDerivation rec {
>        --replace /bin/rm ${busybox}/bin/rm
>    '';
>  
> +  postInstall = ''
> +    rm -rf $out/share/apparmor.d $out/share/init

corrected.
