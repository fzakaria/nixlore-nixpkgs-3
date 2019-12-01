From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.ipv6: port to python
Date: Sun, 01 Dec 2019 10:00:34 +0000
Message-ID: <74758.rc352333002@nixpkgs.nixlore.dev>
In-Reply-To: <74758.patch.6ebf84a3d6e3@nixpkgs.nixlore.dev>
References: <74758@nixpkgs.nixlore.dev> <74758.patch.6ebf84a3d6e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74758#discussion_r352333002
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ipv6.nix b/nixos/tests/ipv6.nix
> @@ -35,51 +35,52 @@ import ./make-test.nix ({ pkgs, lib, ...} : {
> [...]
> -          $client->succeed("ping -c 1 $clientIp >&2");
> -          $client->succeed("ping -c 1 $serverIp >&2");
> -          $client->succeed("curl --fail -g http://[$serverIp]");
> -          $client->fail("curl --fail -g http://[$clientIp]");
> -      };
> -      subtest "privacy extensions", sub {
> -          my $ip = waitForAddress $client, "eth1", "global temporary";
> +      with subtest("privacy extensions"):

```suggestion
      with subtest("Privacy extensions: Global temporary address can be obtained and pinged"):
```
