From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/wireguard: init wg-quick
Date: Thu, 19 Dec 2019 10:45:06 +0000
Message-ID: <74504.rc359796904@nixpkgs.nixlore.dev>
In-Reply-To: <74504.patch.c9a3e1f99c0d@nixpkgs.nixlore.dev>
References: <74504@nixpkgs.nixlore.dev> <74504.patch.c9a3e1f99c0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74504#discussion_r359796904
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wireguard/default.nix b/nixos/tests/wireguard/default.nix
> @@ -9,80 +10,54 @@ import ../make-test-python.nix ({ pkgs, ...} : {
> [...]
> -        ipv4.addresses = lib.singleton {
> -          address = "192.168.0.1";
> -          prefixLength = 24;
> -        };
> -        ipv6.addresses = lib.singleton {
> -          address = "fd00::1";
> -          prefixLength = 64;
> +    peer0 = { lib, ... }: lib.attrsets.recursiveUpdate (

When updating nixos configurations, it's generally safer to use `lib.mkMerge`.
