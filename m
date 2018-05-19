From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WireGuard: Make tools available on other platforms
Date: Sat, 19 May 2018 10:34:11 +0000
Message-ID: <40744.rc189431163@nixpkgs.nixlore.dev>
In-Reply-To: <40744.rc189431006@nixpkgs.nixlore.dev>
References: <40744@nixpkgs.nixlore.dev> <40744.rc189431006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40744#discussion_r189431163
X-GitHub-Login: kirelagin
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

My understanding is that the versions of the module and tools are actually more-or-less independent, but I might be wrong.
I also find current logic with returning a different derivation based on the presence of the `kernel` argument somewhat, um, unorthodox.

> instead of duplicating the package

Which directory will we put it into then? The kernel module _really_ belongs to `os-specific/linux` and tools _really_ do not belong there. I considered having a separate `.nix` file with the source definition, but a) I was not sure which directory to put it into 🙂, b) see my previous point, I believe the versions are independent, so I chose the simplest path.
