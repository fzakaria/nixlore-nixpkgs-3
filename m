From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Wed, 06 Nov 2019 09:38:18 +0000
Message-ID: <71328.rc342996465@nixpkgs.nixlore.dev>
In-Reply-To: <71328.patch.2ea771c1d4e5@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev> <71328.patch.2ea771c1d4e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#discussion_r342996465
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-network-namespace.nix b/nixos/tests/containers-network-namespace.nix
> @@ -0,0 +1,24 @@
> [...]
> +  testScript =
> +    ''
> +      $machine->start;
> +      $machine->waitForUnit('default.target');
> +      $machine->succeed('ip netns') =~ /test/ or die;
> +      $machine->succeed('ip link add dummy1 type dummy');
> +      $machine->succeed('ip link set netns test dummy1');
> +      $machine->succeed('machinectl shell root@test /run/current-system/sw/bin/ip link show dummy1') =~ /dummy1: <BROADCAST,NOARP> mtu/ or die;

Could we dogfood here and use `nixos-container run test ...` instead?
