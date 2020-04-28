From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: test against multiple kernel versions
Date: Tue, 28 Apr 2020 06:18:16 +0000
Message-ID: <86055.rc416355808@nixpkgs.nixlore.dev>
In-Reply-To: <86055.patch.41bd6d261474@nixpkgs.nixlore.dev>
References: <86055@nixpkgs.nixlore.dev> <86055.patch.41bd6d261474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86055#discussion_r416355808
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wireguard/default.nix b/nixos/tests/wireguard/default.nix
> @@ -1,71 +1,28 @@
> [...]
> +, config ? { }
> +, pkgs ? import ../../.. { inherit system config; }
> +}:
> +
> +with pkgs.lib;
> +
> +let
> +  kernelVersionsToTest = [ "4.19" "5.4" "latest" ];

Upstream already performs test on different kernels. I would mainly test that we do not have packaging bugs, which means that we should test a kernel, which has the wireguard module builtin and one that uses the out-of-tree kernel module. Having more kernel will just make testing slower and therefore less maintainable.
