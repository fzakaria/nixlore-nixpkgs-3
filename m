From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard-tools 1.0.20191226 / wireguard 0.0.20191226
Date: Fri, 27 Dec 2019 19:19:20 +0000
Message-ID: <76578.rc361729471@nixpkgs.nixlore.dev>
In-Reply-To: <76578.rc361720894@nixpkgs.nixlore.dev>
References: <76578@nixpkgs.nixlore.dev> <76578.rc361720894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76578#discussion_r361729471
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
> @@ -1,11 +1,16 @@
> -{ stdenv, kernel, wireguard-tools, perl }:
> +{ stdenv, fetchzip, kernel, perl, wireguard-tools }:
>  
>  # module requires Linux >= 3.10 https://www.wireguard.io/install/#kernel-requirements
>  assert stdenv.lib.versionAtLeast kernel.version "3.10";

I wasn't sure if it was appropriate since the 5.6 kernel isn't included in `nixpkgs` yet. Added assertion and rebased.
