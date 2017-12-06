From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Wed, 06 Dec 2017 00:29:34 +0000
Message-ID: <27688.rc155117188@nixpkgs.nixlore.dev>
In-Reply-To: <27688.patch.c1bed05e3417@nixpkgs.nixlore.dev>
References: <27688@nixpkgs.nixlore.dev> <27688.patch.c1bed05e3417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688#discussion_r155117188
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -305,6 +315,29 @@ let
> [...]
> +      (mkRemovedOptionModule [ "subnetMask" ] ''
> +        Supply a prefix length instead; use option
> +        networking.interfaces.<name>.ipv{4,6}.addresses'')
> +      (mkMergedOptionModule
> +        [ [ "ipAddress" ] [ "prefixLength" ] ]
> +        [ "ipv4" "addresses" ]
> +        (cfg: with cfg;
> +          lib.optional (ipAddress != null && prefixLength != null)

There is a minor problem here.
If `ipAddress` is set but `prefixLength` isn't, this still evaluates to true and gives a type error. `prefixLength` isn't `null` for some reason.
