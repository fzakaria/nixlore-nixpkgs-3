From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: test against multiple kernel versions
Date: Mon, 11 May 2020 11:22:23 +0000
Message-ID: <86055.rc422970204@nixpkgs.nixlore.dev>
In-Reply-To: <86055.rc416355808@nixpkgs.nixlore.dev>
References: <86055@nixpkgs.nixlore.dev> <86055.rc416355808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86055#discussion_r422970204
X-GitHub-Login: asymmetric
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

Am I correct in thinking that from the next NixOS release, there won't be an out-of-tree variant anymore?
