From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard-tools 1.0.20191226 / wireguard 0.0.20191226
Date: Fri, 27 Dec 2019 18:28:24 +0000
Message-ID: <76578.rc361720894@nixpkgs.nixlore.dev>
In-Reply-To: <76578.patch.9681bc7147ef@nixpkgs.nixlore.dev>
References: <76578@nixpkgs.nixlore.dev> <76578.patch.9681bc7147ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76578#discussion_r361720894
X-GitHub-Login: Ma27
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

Am I missing any reason why you didn't add a `versionOlder kernel.version "5.6"` assertion?
