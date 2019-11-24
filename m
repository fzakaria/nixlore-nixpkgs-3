From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.bees: port to python
Date: Sun, 24 Nov 2019 15:04:11 +0000
Message-ID: <74001.rc349928967@nixpkgs.nixlore.dev>
In-Reply-To: <74001.patch.ca12e08caabc@nixpkgs.nixlore.dev>
References: <74001@nixpkgs.nixlore.dev> <74001.patch.ca12e08caabc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74001#discussion_r349928967
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bees.nix b/nixos/tests/bees.nix
> @@ -29,27 +29,31 @@ import ./make-test.nix ({ lib, ... }:
> [...]
> -    $machine->succeed("sync");
> -    $machine->fail(q(${someContentIsShared "/aux1"}));
> -    $machine->fail(q(${someContentIsShared "/aux2"}));
> -    $machine->succeed("systemctl start beesd\@aux1.service");
> +    machine.succeed("dd if=/dev/urandom of=/aux1/dedup-me-1 bs=1M count=8")
> +    machine.succeed("cp --reflink=never /aux1/dedup-me-1 /aux1/dedup-me-2")
> +    machine.succeed("cp --reflink=never /aux1/* /aux2/")
> +    machine.succeed("sync")

these are a lot of commands on the same machine without use of intermediate outputs. how about combining them all in one `succeed` call to increase readability?
