From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/wireguard: init wg-quick
Date: Thu, 19 Dec 2019 16:47:31 +0000
Message-ID: <74504.rc359960218@nixpkgs.nixlore.dev>
In-Reply-To: <74504.rc359796904@nixpkgs.nixlore.dev>
References: <74504@nixpkgs.nixlore.dev> <74504.rc359796904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74504#discussion_r359960218
X-GitHub-Login: d-xo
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

Done. I'm curious what the difference is though? I couldn't find any documentation for `lib.mkMerge` in the nixpkgs manual...
