From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Tue, 05 Nov 2019 19:48:58 +0000
Message-ID: <71328.rc342764699@nixpkgs.nixlore.dev>
In-Reply-To: <71328.patch.b6d0a66bb15f@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev> <71328.patch.b6d0a66bb15f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#discussion_r342764699
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -89,6 +89,10 @@ let
>          extraFlags+=" --private-network"
>        fi
>  
> +      if [ -n "$NETWORK_NAMESPACE" ]; then
> +        extraFlags+=" --network-namespace-path /run/netns/$NETWORK_NAMESPACE"

```suggestion
        extraFlags+=" --network-namespace-path=/run/netns/$NETWORK_NAMESPACE"
```

For consistency with other usages below.
