From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightdm: hardcode path to plymouth
Date: Sun, 13 Oct 2019 00:47:41 +0000
Message-ID: <71064.rc334258122@nixpkgs.nixlore.dev>
In-Reply-To: <71064.patch.9d857244d9f5@nixpkgs.nixlore.dev>
References: <71064@nixpkgs.nixlore.dev> <71064.patch.9d857244d9f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71064#discussion_r334258122
X-GitHub-Login: matthewbauer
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

These directories don't look like they exist?
