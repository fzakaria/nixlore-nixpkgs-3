From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.ec2: Port tests that depend on common/ec2.nix
Date: Thu, 13 Feb 2020 12:15:57 +0000
Message-ID: <79696.rc378824543@nixpkgs.nixlore.dev>
In-Reply-To: <79696.patch.c32369676ba8@nixpkgs.nixlore.dev>
References: <79696@nixpkgs.nixlore.dev> <79696.patch.c32369676ba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79696#discussion_r378824543
X-GitHub-Login: flokli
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

I don't really understand why we invoke qemu here manually - shouldn't that be job of the testing harness and abstracted away entirely? If it's just to pass in the metadata, maybe add a knob in the harness, and wrap the creation of the metadata inside a nix derivation, instead of the test driver script?
