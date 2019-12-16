From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 11:47:04 +0000
Message-ID: <75721.rc358190302@nixpkgs.nixlore.dev>
In-Reply-To: <75721.rc358079204@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.rc358079204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358190302
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -155,38 +155,38 @@ let
> [...]
> -          $router->waitUntilSucceeds("ping -c 1 192.168.2.1");
> -          $router->waitUntilSucceeds("ping -c 1 192.168.2.2");
> -          $router->waitUntilSucceeds("ping -c 1 fd00:1234:5678:2::1");
> -          $router->waitUntilSucceeds("ping -c 1 fd00:1234:5678:2::2");
> +          client.wait_until_succeeds("ip addr show dev eth1 | grep -q '192.168.1'")
> +          client.wait_until_succeeds("ip addr show dev eth1 | grep -q 'fd00:1234:5678:1:'")
> +          client.wait_until_succeeds("ip addr show dev eth2 | grep -q '192.168.2'")
> +          client.wait_until_succeeds("ip addr show dev eth2 | grep -q 'fd00:1234:5678:2:'")

One suggestion I could look into later:
Add a method `wait_until_<complete?>` that returns as context manager, so something like this is possible:
```python
with machine.wait_until_complete("ip addr show dev eth2") as result:
    assert  '192.168.2' in result
    assert 'fd00:1234:5678:2:' in result
```
The idea is to have the complete context repeat instead of the single call
