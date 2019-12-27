From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard-tools 1.0.20191226 / wireguard 0.0.20191226
Date: Fri, 27 Dec 2019 22:20:42 +0000
Message-ID: <76578.rc361755168@nixpkgs.nixlore.dev>
In-Reply-To: <76578.patch.9681bc7147ef@nixpkgs.nixlore.dev>
References: <76578@nixpkgs.nixlore.dev> <76578.patch.9681bc7147ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76578#discussion_r361755168
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
> @@ -1,11 +1,18 @@
> -{ stdenv, kernel, wireguard-tools, perl }:
> +{ stdenv, fetchzip, kernel, perl, wireguard-tools }:
>  
>  # module requires Linux >= 3.10 https://www.wireguard.io/install/#kernel-requirements
>  assert stdenv.lib.versionAtLeast kernel.version "3.10";
> +# wireguard upstreamed since 5.6 https://lists.zx2c4.com/pipermail/wireguard/2019-December/004704.html
> +assert stdenv.lib.versionOlder kernel.version "5.6";

Is "assert" the logic we actually want? In 5.6, the module will already be provided. Maybe the best action in that case is to make the install/build part of this a no-op, or similar?
