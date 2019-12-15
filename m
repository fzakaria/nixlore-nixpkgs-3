From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Port NixOS tests to python
Date: Sun, 15 Dec 2019 18:12:57 +0000
Message-ID: <75701.rc357995706@nixpkgs.nixlore.dev>
In-Reply-To: <75701.patch.e96802ccb22f@nixpkgs.nixlore.dev>
References: <75701@nixpkgs.nixlore.dev> <75701.patch.e96802ccb22f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75701#discussion_r357995706
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/quagga.nix b/nixos/tests/quagga.nix
> @@ -74,23 +74,23 @@ import ./make-test.nix ({ pkgs, ... }:
> [...]
> +              gw.wait_until_succeeds("vtysh -c 'show ip ospf neighbor' | grep Full")
> +              gw.wait_until_succeeds("vtysh -c 'show ip route' | grep '^O>'")
>  
>            # Test ICMP.
> -          $client->succeed("ping -c 3 server >&2");
> +          client.succeed("ping -c 3 server >&2")
>  
>            # Test whether HTTP works.

these comments are also great candidates for `subtest` titles.
