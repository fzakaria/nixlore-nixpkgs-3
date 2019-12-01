From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.containers*: port rest to python
Date: Sun, 01 Dec 2019 09:33:23 +0000
Message-ID: <74761.rc352331354@nixpkgs.nixlore.dev>
In-Reply-To: <74761.patch.6fbb76cf7664@nixpkgs.nixlore.dev>
References: <74761@nixpkgs.nixlore.dev> <74761.patch.6fbb76cf7664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74761#discussion_r352331354
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-extra_veth.nix b/nixos/tests/containers-extra_veth.nix
> @@ -52,52 +52,59 @@ import ./make-test.nix ({ pkgs, ...} : {
> [...]
>  
> -      # Ensure the veth1 is part of br1 on the host
> -      $machine->succeed("ip link show veth1") =~ /master br1/ or die;
> +      with subtest("Ensure the veth1 is part of br1 on the host"):
> +          out = machine.succeed("ip link show veth1")
> +          assert "master br1" in out
>  
>        # Debug

there's a lot to comment out in debug cases. Is it likely that all these prints will help in case this test fails in the future? if so, why not add some constant `DEBUG_OUTPUT` in the beginning of the test and then put these commands into some conditional - then the debugging user can simply set one variable to `True` and get it all with less work.
