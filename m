From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.containers*: port rest to python
Date: Sun, 01 Dec 2019 09:35:47 +0000
Message-ID: <74761.rc352331519@nixpkgs.nixlore.dev>
In-Reply-To: <74761.patch.6fbb76cf7664@nixpkgs.nixlore.dev>
References: <74761@nixpkgs.nixlore.dev> <74761.patch.6fbb76cf7664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74761#discussion_r352331519
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-physical_interfaces.nix b/nixos/tests/containers-physical_interfaces.nix
> @@ -86,48 +86,55 @@ import ./make-test.nix ({ pkgs, ...} : {
> [...]
> -    };
> +    start_all()
> +
> +    with subtest("prepare server"):
> +        server.wait_for_unit("default.target")
> +        server.succeed("ip link show dev eth1 >&2")
> +
> +    with subtest("simple physical interface"):

```suggestion
    with subtest("Simple physical interface is up"):
```
