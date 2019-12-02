From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.containers*: port rest to python
Date: Mon, 02 Dec 2019 19:39:33 +0000
Message-ID: <74761.rc352789659@nixpkgs.nixlore.dev>
In-Reply-To: <74761.patch.6fbb76cf7664@nixpkgs.nixlore.dev>
References: <74761@nixpkgs.nixlore.dev> <74761.patch.6fbb76cf7664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74761#discussion_r352789659
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-extra_veth.nix b/nixos/tests/containers-extra_veth.nix
> @@ -52,52 +52,63 @@ import ./make-test.nix ({ pkgs, ...} : {
> [...]
> -      # Stop the container.
> -      $machine->succeed("nixos-container stop webserver");
> -      $machine->fail("ping -n -c 1 192.168.1.100 >&2");
> -      $machine->fail("ping -n -c 1 192.168.2.100 >&2");
> -
> -      # Destroying a declarative container should fail.
> -      $machine->fail("nixos-container destroy webserver");
> +      DEBUG_OUTPUT = False

This (and the conditionals further down) should probably go away.
