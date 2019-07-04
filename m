From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Thu, 04 Jul 2019 15:26:24 +0000
Message-ID: <61312.rc300443960@nixpkgs.nixlore.dev>
In-Reply-To: <61312.rc299379036@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.rc299379036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r300443960
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,358 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +

Applied, with two exceptions

* I still refer to the sub-namespaces in lib, like `inherit (lib.options) mkOption`. I faintly recall having read somewhere that putting all library elements in the `lib` namespace was a bad idea (I can't find it and I might be wrong about this). While I guess this will never be reverted, I don't want to stand in the way of doing so.
* I didn't add an `inherit` line for libraries with only one element to be imported. In such cases I feel short code weight more than readability (but that's probably a matter of taste).
