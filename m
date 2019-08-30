From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{namecoind,bitcoind}: removing the altcoin prefix
Date: Fri, 30 Aug 2019 17:43:39 +0000
Message-ID: <67777.rc319613795@nixpkgs.nixlore.dev>
In-Reply-To: <67777.patch.74d7ce42485a@nixpkgs.nixlore.dev>
References: <67777@nixpkgs.nixlore.dev> <67777.patch.74d7ce42485a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67777#discussion_r319613795
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -59,7 +59,7 @@ in {
>  
>        package = mkOption {
>          type = types.package;
> -        default = pkgs.altcoins.bitcoind;
> +        default = pkgs.bitcoind;
>          defaultText = "pkgs.altcoins.bitcoind";

This should be the last reference
```suggestion
        defaultText = "pkgs.bitcoind";
```
