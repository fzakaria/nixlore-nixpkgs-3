From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Tue, 14 Sep 2021 21:34:43 +0000
Message-ID: <81172.rc708649888@nixpkgs.nixlore.dev>
In-Reply-To: <81172.rc708646810@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev> <81172.rc708646810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#discussion_r708649888
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      libmnl libnftnl libpcap
>      gmp jansson readline
> -  ] ++ optional withXtables iptables
> +  ] ++ optional withXtables iptables-nftables-compat

I think everything is correct.
The iptables package is used, which is compatible with the nftables syntax.
