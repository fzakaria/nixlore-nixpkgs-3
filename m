From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 07:14:26 +0000
Message-ID: <75721.rc358079103@nixpkgs.nixlore.dev>
In-Reply-To: <75721.patch.98d562f0b347@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.patch.98d562f0b347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358079103
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -102,35 +102,35 @@ let
> [...]
> +          router.wait_until_succeeds("ping -c 1 192.168.2.1")
> +          router.wait_until_succeeds("ping -c 1 192.168.2.2")
>  
>            # Test default gateway
> -          $router->waitUntilSucceeds("ping -c 1 192.168.3.1");
> -          $client->waitUntilSucceeds("ping -c 1 192.168.3.1");
> +          router.wait_until_succeeds("ping -c 1 192.168.3.1")
> +          client.wait_until_succeeds("ping -c 1 192.168.3.1")

why not:

```python
vlan1_ips = [  "192.168.1.1", " 192.168.1.2", " 192.168.1.3",  "192.168.1.10" ]
vlan2_ips = [  "192.168.2.1", " 192.168.2.2" ]
gateway_ip = "192.168.3.1"

def ping_until_succeeds(machine, addr):
    machine.wait_until_succeeds(f"ping -c 1 {addr}")

with subtest("Test VLAN 1"):
    for machine in client, router:
        for ip in vlan1_ips:
            ping_until_succeeds(machine, ip)

with subtest("Test VLAN 2"):
     for machine in client, router:
         for ip in vlan2_ips:
            ping_until_succeeds(machine, ip)

with subtest("Test default gateway"):
    ping_until_succeeds(router, gateway_ip)
    ping_until_succeeds(client, gateway_ip)
```
