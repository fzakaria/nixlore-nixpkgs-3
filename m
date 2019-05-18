From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: add 'namespace' option to set interface netns
Date: Sat, 18 May 2019 09:45:50 +0000
Message-ID: <60983.rc285336294@nixpkgs.nixlore.dev>
In-Reply-To: <60983.rc285268865@nixpkgs.nixlore.dev>
References: <60983@nixpkgs.nixlore.dev> <60983.rc285268865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60983#discussion_r285336294
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -112,6 +112,19 @@ let
> [...]
> +
> +      namespace = mkOption {
> +        default = null;
> +        type = with types; nullOr str;
> +        example = "container";
> +        description = ''
> +          Advanced: move the created wireguard interface into a network namespace,
> +          as described in the first part of https://www.wireguard.com/netns/ .

```suggestion
          as described in the first part of https://www.wireguard.com/netns/.
```
