From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Tue, 10 Dec 2019 16:14:55 +0000
Message-ID: <71328.rc356133248@nixpkgs.nixlore.dev>
In-Reply-To: <71328.rc352876420@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev> <71328.rc352876420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#discussion_r356133248
X-GitHub-Login: d-xo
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

Thanks! Checking in `/sys` was a little problematic from another network namespace (see: https://unix.stackexchange.com/questions/457025/switching-into-a-network-namespace-does-not-change-sys-class-net), so I rewrote using `ip -j l`.
