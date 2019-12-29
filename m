From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard-tools 1.0.20191226 / wireguard 0.0.20191226
Date: Sun, 29 Dec 2019 21:48:50 +0000
Message-ID: <76578.rc361874189@nixpkgs.nixlore.dev>
In-Reply-To: <76578.rc361873781@nixpkgs.nixlore.dev>
References: <76578@nixpkgs.nixlore.dev> <76578.rc361873781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76578#discussion_r361874189
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
> @@ -1,11 +1,17 @@
> [...]
> +{ stdenv, fetchzip, kernel, perl, wireguard-tools }:
>  
>  # module requires Linux >= 3.10 https://www.wireguard.io/install/#kernel-requirements
>  assert stdenv.lib.versionAtLeast kernel.version "3.10";
>  
> -stdenv.mkDerivation {
> +# wireguard upstreamed since 5.6 https://lists.zx2c4.com/pipermail/wireguard/2019-December/004704.html
> +mkIf (stdenv.lib.versionOlder kernel.version "5.6") stdenv.mkDerivation rec {

apologies, this is a wip commit, did not mean to push.
