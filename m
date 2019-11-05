From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Tue, 05 Nov 2019 19:51:32 +0000
Message-ID: <71328.rc342765906@nixpkgs.nixlore.dev>
In-Reply-To: <71328.patch.b6d0a66bb15f@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev> <71328.patch.b6d0a66bb15f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#discussion_r342765906
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -490,6 +494,13 @@ in
>                                  This might be fixed in the future. See https://github.com/NixOS/nixpkgs/issues/38509
>                                '';
>                              }
> +                            {
> +                              assertion =  (config.privateNetwork || length config.interfaces != 0) -> config.networkNamespace == null;
> +                              message = ''
> +                                `networkNamespace` cannot be set if `privateNetwork` is enabled, or if any interfaces
> +                                should be moved into the container network namespace

I would stick to listing options that have to be changed, so saying: "or if `interfaces` is not empty".

Otherwise it's hard to know what exactly you have to change.
