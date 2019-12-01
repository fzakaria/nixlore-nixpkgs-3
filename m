From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.containers*: port rest to python
Date: Sun, 01 Dec 2019 09:31:36 +0000
Message-ID: <74761.rc352331247@nixpkgs.nixlore.dev>
In-Reply-To: <74761.patch.6fbb76cf7664@nixpkgs.nixlore.dev>
References: <74761@nixpkgs.nixlore.dev> <74761.patch.6fbb76cf7664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74761#discussion_r352331247
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-extra_veth.nix b/nixos/tests/containers-extra_veth.nix
> @@ -52,52 +52,59 @@ import ./make-test.nix ({ pkgs, ...} : {
> [...]
> -      $machine->succeed("nixos-container list") =~ /webserver/ or die;
> +      machine.wait_for_unit("default.target")
> +      out = machine.succeed("nixos-container list")
> +      assert "webserver" in out
>  
> -      # Status of the webserver container.
> -      $machine->succeed("nixos-container status webserver") =~ /up/ or die;
> +      with subtest("Status of the webserver container"):

in failure cases, the subtest title should ideally tell you what the high-level expectations are. While the container will have *some* kind of status, it is most helpful when the title says "Status of webserver container is UP".
