From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 07:08:40 +0000
Message-ID: <75721.rc358077787@nixpkgs.nixlore.dev>
In-Reply-To: <75721.patch.98d562f0b347@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.patch.98d562f0b347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358077787
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -75,10 +75,10 @@ let
> [...]
> -        startAll;
> -        $machine->waitForUnit("network.target");
> -        $machine->succeed("ip addr show lo | grep -q 'inet 127.0.0.1/8 '");
> -        $machine->succeed("ip addr show lo | grep -q 'inet6 ::1/128 '");
> +        start_all()
> +        machine.wait_for_unit("network.target")
> +        machine.succeed("ip addr show lo | grep -q 'inet 127.0.0.1/8 '")
> +        machine.succeed("ip addr show lo | grep -q 'inet6 ::1/128 '")

why not:

```python
loopback_addresses = machine.succeed("ip addr show lo")
assert "inet 127.0.0.1/8" in loopback_addresses
assert "inet6 ::1/128" in loopback_addresses
```
