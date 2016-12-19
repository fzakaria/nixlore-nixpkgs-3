From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20161209 -> 0.0.20161218
Date: Mon, 19 Dec 2016 12:37:06 +0000
Message-ID: <21277.rc93023214@nixpkgs.nixlore.dev>
In-Reply-To: <21277.patch.9522e59a3b5f@nixpkgs.nixlore.dev>
References: <21277@nixpkgs.nixlore.dev> <21277.patch.9522e59a3b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21277#discussion_r93023214
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wireguard/0.0.20161209.nix b/pkgs/os-specific/linux/wireguard/0.0.20161209.nix
> @@ -0,0 +1,9 @@
> +{ stdenv, fetchurl, libmnl, iproute, kernel ? null }:
> +
> +# 0.0.20161216 introduced a non-backwards protocol change.
> +# this version is kept around to have a version compatible with nixos stable.

No. This is not okay. Do not keep this old version around. Stability with the wireguard snapshots has NEVER been guaranteed and there have been several warnings about it. It will be broken away. Absolutely do not merge this old version into Nix.
