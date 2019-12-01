From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.ipv6: port to python
Date: Sun, 01 Dec 2019 16:34:01 +0000
Message-ID: <74758.rc352356931@nixpkgs.nixlore.dev>
In-Reply-To: <74758.patch.6ebf84a3d6e3@nixpkgs.nixlore.dev>
References: <74758@nixpkgs.nixlore.dev> <74758.patch.6ebf84a3d6e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74758#discussion_r352356931
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ipv6.nix b/nixos/tests/ipv6.nix
> @@ -35,51 +35,52 @@ import ./make-test.nix ({ pkgs, lib, ...} : {
> [...]
> -          my $serverIp = waitForAddress $server, "eth1", "link";
> -          $client->succeed("ping -c 1 $clientIp%eth1 >&2");
> -          $client->succeed("ping -c 1 $serverIp%eth1 >&2");
> -      };
> +      with subtest("Global addresses can be obtained, pinged, and reached via http"):
> +          client_ip = wait_for_address(client, "eth1", "global")
> +          server_ip = wait_for_address(server, "eth1", "global")
> +          client.succeed(f"ping -c 1 {client_ip} >&2")

Nondeterministically fails here:
```
Global addresses can be obtained, pinged, and reached via http
client: waiting for success: [ `ip -o -6 addr show dev eth1 scope global | grep -v tentative | wc -l` -ge 1 ]
(1.30 seconds)
client: must succeed: ip -o -6 addr show dev eth1 scope global
(0.02 seconds)
client: global address on eth1 is fd60:cc69:b537:1:3c07:a443:4fa4:3c57
server: waiting for success: [ `ip -o -6 addr show dev eth1 scope global | grep -v tentative | wc -l` -ge 1 ]
(0.04 seconds)
server: must succeed: ip -o -6 addr show dev eth1 scope global
(0.01 seconds)
server: global address on eth1 is fd60:cc69:b537:1:40a5:827c:a880:d577
client: must succeed: ping -c 1 fd60:cc69:b537:1:3c07:a443:4fa4:3c57 >&2
client # PING fd60:cc69:b537:1:3c07:a443:4fa4:3c57(fd60:cc69:b537:1:3c07:a443:4fa4:3c57) 56 data bytes
client # From fd60:cc69:b537:1:3c07:a443:4fa4:3c57 icmp_seq=1 Destination unreachable: Address unreachable
client #
client # --- fd60:cc69:b537:1:3c07:a443:4fa4:3c57 ping statistics ---
client # 1 packets transmitted, 0 received, +1 errors, 100% packet loss, time 0ms
client #
client: output:
error: command `ping -c 1 fd60:cc69:b537:1:3c07:a443:4fa4:3c57 >&2` failed (exit code 1)
```
