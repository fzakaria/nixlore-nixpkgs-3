From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] mpd: 0.20.13 -> 0.21.16
Date: Sat, 15 Jun 2019 23:44:11 +0000
Message-ID: <57608.rc294062676@nixpkgs.nixlore.dev>
In-Reply-To: <57608.patch.7620da094f1d@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev> <57608.patch.7620da094f1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608#discussion_r294062676
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -1,148 +1,151 @@
> [...]
>  
> -in stdenv.mkDerivation rec {
> -  name = "mpd-${version}";
> -  version = "${major}${if minor == "" then "" else "." + minor}";
> +  lib = stdenv.lib;
> +  mkDisable = f: "-D${f}=disabled";
> +  mkEnable = f: "-D${f}=enabled";
> +  keys = lib.mapAttrsToList (k: v: k);

This is `builtins.attrNames`
