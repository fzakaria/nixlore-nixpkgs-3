From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 15:03:08 +0000
Message-ID: <75721.rc358281807@nixpkgs.nixlore.dev>
In-Reply-To: <75721.rc358079204@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.rc358079204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358281807
X-GitHub-Login: tfc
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

That looks interesting. That i suggested this on `wait_until_complete` code was my mistake (i am usually suggesting this on `succeed` calls for the reasons you state). Building extra-library is of course out of scope for this PR. Feel free to ignore.
