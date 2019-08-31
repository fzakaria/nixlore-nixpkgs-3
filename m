From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable work variant firewall with iptables-compat
Date: Sat, 31 Aug 2019 13:08:01 +0000
Message-ID: <66953.rc319723665@nixpkgs.nixlore.dev>
In-Reply-To: <66953.rc319722620@nixpkgs.nixlore.dev>
References: <66953@nixpkgs.nixlore.dev> <66953.rc319722620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66953#discussion_r319723665
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iptables/default.nix b/pkgs/os-specific/linux/iptables/default.nix
> @@ -1,32 +1,49 @@
> [...]
> +
> +with stdenv.lib;
>  
>  stdenv.mkDerivation rec {
> -  pname = "iptables";
>    version = "1.8.3";
> +  pname = "iptables";
> +  name = pname + "-" + (if modeCompat then "compat" else "legacy") + "-" + version;

Fixed.
