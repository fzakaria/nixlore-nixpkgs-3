From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.containers*: port rest to python
Date: Sun, 08 Dec 2019 17:17:17 +0000
Message-ID: <74761.rc355200971@nixpkgs.nixlore.dev>
In-Reply-To: <74761.rc352789807@nixpkgs.nixlore.dev>
References: <74761@nixpkgs.nixlore.dev> <74761.rc352789807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74761#discussion_r355200971
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-extra_veth.nix b/nixos/tests/containers-extra_veth.nix
> @@ -52,52 +52,63 @@ import ./make-test.nix ({ pkgs, ...} : {
> [...]
> -      $machine->fail("ping -n -c 1 192.168.2.100 >&2");
> -
> -      # Destroying a declarative container should fail.
> -      $machine->fail("nixos-container destroy webserver");
> +      DEBUG_OUTPUT = False
> +
> +      machine.wait_for_unit("default.target")
> +      out = machine.succeed("nixos-container list")

I've changed this to `assert "substr" in machine.succeed("cmd")` which seems to be widely used.
