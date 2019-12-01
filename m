From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.ipv6: port to python
Date: Sun, 01 Dec 2019 09:59:34 +0000
Message-ID: <74758.rc352332941@nixpkgs.nixlore.dev>
In-Reply-To: <74758.patch.6ebf84a3d6e3@nixpkgs.nixlore.dev>
References: <74758@nixpkgs.nixlore.dev> <74758.patch.6ebf84a3d6e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74758#discussion_r352332941
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ipv6.nix b/nixos/tests/ipv6.nix
> @@ -35,51 +35,52 @@ import ./make-test.nix ({ pkgs, lib, ...} : {
> [...]
> +          client.succeed("ping -c 1 ::1 >&2")
> +          client.fail("ping -c 1 ::2 >&2")
>  
> -      subtest "loopback address", sub {
> -          $client->succeed("ping -c 1 ::1 >&2");
> -          $client->fail("ping -c 1 ::2 >&2");
> -      };
> +      with subtest("local link addressing"):

```suggestion
      with subtest("Local link addresses can be obtained and pinged"):
```
