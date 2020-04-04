From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.ec2: Port tests that depend on common/ec2.nix
Date: Sat, 04 Apr 2020 23:12:33 +0000
Message-ID: <79696.rc403564662@nixpkgs.nixlore.dev>
In-Reply-To: <79696.rc378824543@nixpkgs.nixlore.dev>
References: <79696@nixpkgs.nixlore.dev> <79696.rc378824543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79696#discussion_r403564662
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/ec2.nix b/nixos/tests/common/ec2.nix
> @@ -20,30 +20,44 @@ with pkgs.lib;
> [...]
> +        # Note: we use net=169.0.0.0/8 rather than
> +        # net=169.254.0.0/16 to prevent dhcpcd from getting horribly
> +        # confused. (It would get a DHCP lease in the 169.254.*
> +        # range, which it would then configure and prompty delete
> +        # again when it deletes link-local addresses.) Ideally we'd
> +        # turn off the DHCP server, but qemu does not have an option
> +        # to do that.
> +        start_command = (

I think a new qemu image is created because the provided image is readonly since it is in the store. This new qemu image uses "copy on write" from provided image.

Then, a comment mentions an issue with the qemu embeded dhcp server. To make it working, the network configuration of the machine needs to be explicitly specified.

I think this use case is really different from other NIxOS tests because we use a prebuilt image (no shared store...), and we need to do some tricks on the network configuration of the machine.  This could explain why this test is a bit different!
