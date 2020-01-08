From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.hardened: port to python
Date: Wed, 08 Jan 2020 10:46:09 +0000
Message-ID: <76708.rc364169418@nixpkgs.nixlore.dev>
In-Reply-To: <76708.patch.462ce608e2f4@nixpkgs.nixlore.dev>
References: <76708@nixpkgs.nixlore.dev> <76708.patch.462ce608e2f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76708#discussion_r364169418
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hardened.nix b/nixos/tests/hardened.nix
> @@ -43,83 +43,80 @@ import ./make-test.nix ({ pkgs, ...} : {
> [...]
> -      };
> +      with subtest("extra-module-packages"):
> +          machine.succeed("grep -Fq wireguard /proc/modules")
>  
>        # Test hidepid
> -      subtest "hidepid", sub {
> -          $machine->succeed("grep -Fq hidepid=2 /proc/mounts");
> +      with subtest("hidepid"):

it would be cool if all subtest titles would be at least short sentences that describe your high-level expectation, instead of containing just one word.
