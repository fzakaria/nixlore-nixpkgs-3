From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: test against multiple kernel versions
Date: Mon, 11 May 2020 11:45:59 +0000
Message-ID: <86055.rc422981894@nixpkgs.nixlore.dev>
In-Reply-To: <86055.rc416355808@nixpkgs.nixlore.dev>
References: <86055@nixpkgs.nixlore.dev> <86055.rc416355808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86055#discussion_r422981894
X-GitHub-Login: Ma27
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

I don't think so, 4.14 and 4.9 are still supported then (https://www.kernel.org/category/releases.html)
