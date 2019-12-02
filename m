From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Mon, 02 Dec 2019 21:48:50 +0000
Message-ID: <71328.rc352876420@nixpkgs.nixlore.dev>
In-Reply-To: <71328.patch.2ea771c1d4e5@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev> <71328.patch.2ea771c1d4e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#discussion_r352876420
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-network-namespace.nix b/nixos/tests/containers-network-namespace.nix
> @@ -0,0 +1,38 @@
> [...]
> +    ''
> +      machine.start()
> +      machine.wait_for_unit("default.target")
> +
> +      assert "alice" in machine.succeed("ip netns"), "alice: missing network namespace"
> +      machine.succeed("ip -n alice link add alice_nic type dummy")
> +      assert "alice_nic: <BROADCAST,NOARP> mtu" in machine.succeed(
> +          "nixos-container run alice /run/current-system/sw/bin/ip link show alice_nic"

That output might not be stable - If you want to extract things from `ip l`, you should use the `-j` option.

However, in that case we only want to check if the interface exists - checking in `/sys/class/net/$ifname` should be sufficient.
