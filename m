From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 09:49:40 +0000
Message-ID: <75721.rc358136843@nixpkgs.nixlore.dev>
In-Reply-To: <75721.rc358079204@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.rc358079204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358136843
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

Not that straight forward with `wait_until_succeeds`.
We would have to re-implement the 'waiting' to group multiple tests here.
I'm not sure if that is desirable.
