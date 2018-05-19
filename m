From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WireGuard: Make tools available on other platforms
Date: Sat, 19 May 2018 11:33:02 +0000
Message-ID: <40744.rc189432332@nixpkgs.nixlore.dev>
In-Reply-To: <40744.rc189431006@nixpkgs.nixlore.dev>
References: <40744@nixpkgs.nixlore.dev> <40744.rc189431006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40744#discussion_r189432332
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
> @@ -1,73 +1,39 @@
> [...]
> -let
> +stdenv.mkDerivation rec {
>    name = "wireguard-${version}";
> -
>    version = "0.0.20180514";
>  
> -  src = fetchurl {
> +  src = fetchzip {

Userspace and kernelspace need to be kept in think. If the netlink interface is extended they might become incompatible. This might change when wireguard gets upstream, but we are not there yet.
