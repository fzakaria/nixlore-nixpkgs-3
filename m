From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.ipv6: port to python
Date: Sun, 01 Dec 2019 10:00:02 +0000
Message-ID: <74758.rc352332976@nixpkgs.nixlore.dev>
In-Reply-To: <74758.patch.6ebf84a3d6e3@nixpkgs.nixlore.dev>
References: <74758@nixpkgs.nixlore.dev> <74758.patch.6ebf84a3d6e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74758#discussion_r352332976
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ipv6.nix b/nixos/tests/ipv6.nix
> @@ -35,51 +35,52 @@ import ./make-test.nix ({ pkgs, lib, ...} : {
> [...]
>  
> -      subtest "local link addressing", sub {
> -          my $clientIp = waitForAddress $client, "eth1", "link";
> -          my $serverIp = waitForAddress $server, "eth1", "link";
> -          $client->succeed("ping -c 1 $clientIp%eth1 >&2");
> -          $client->succeed("ping -c 1 $serverIp%eth1 >&2");
> -      };
> +      with subtest("global addressing"):

```suggestion
      with subtest("Global addresses can be obtained, pinged, and reached via http"):
```
