From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: add 'namespace' option to set interface netns
Date: Fri, 17 May 2019 20:41:10 +0000
Message-ID: <60983.rc285281862@nixpkgs.nixlore.dev>
In-Reply-To: <60983.patch.8c9b9e7edd18@nixpkgs.nixlore.dev>
References: <60983@nixpkgs.nixlore.dev> <60983.patch.8c9b9e7edd18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60983#discussion_r285281862
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -255,38 +270,43 @@ let
> [...]
>  
> -          ip link set up dev ${name}
> +          ${ipns} link set up dev ${name}
>  
>            ${optionalString (values.allowedIPsAsRoutes != false) (concatStringsSep "\n" (concatMap (peer:
>                (map (allowedIP:
> -                "ip route replace ${allowedIP} dev ${name} table ${values.table}"
> +                "${ipns} route replace ${allowedIP} dev ${name} table ${values.table}"

The [wireguard netns guide](https://www.wireguard.com/netns/) does 

```
ip -n container route add default dev wg0
```

Is this a relevant difference?
