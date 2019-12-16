From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 09:59:21 +0000
Message-ID: <75721.rc358141646@nixpkgs.nixlore.dev>
In-Reply-To: <75721.rc358080930@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.rc358080930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358141646
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -550,25 +544,31 @@ let
> [...]
> -          $clientWithPrivacy->waitUntilSucceeds("! ip route get fd00:1234:5678:1::1 | grep -q ':[a-f0-9]*ff:fe[a-f0-9]*:'");
> -
> -          # Test address used is EUI-64
> -          $client->waitUntilSucceeds("ip route get fd00:1234:5678:1::1 | grep -q ':[a-f0-9]*ff:fe[a-f0-9]*:'");
> +          client_with_privacy.wait_until_succeeds(
> +              "ip addr show dev eth1 | grep -q 'fd00:1234:5678:1:'"
> +          )
> +          client.wait_until_succeeds("ip addr show dev eth1 | grep -q 'fd00:1234:5678:1:'")

see `wait_until_succeeds` [above.](https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358136843)
