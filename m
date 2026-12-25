From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add PKCS#11 support for LUKS unlocking
Date: Fri, 25 Dec 2026 09:27:30 +0000
Message-ID: <607101.rc5054077658@nixpkgs.nixlore.dev>
In-Reply-To: <607101.patch.dac09afb8c9e@nixpkgs.nixlore.dev>
References: <607101@nixpkgs.nixlore.dev> <607101.patch.dac09afb8c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607101#discussion_r5054077658
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225092730.JJPz6_i25zq_3NtYV3T4RTpH5lrJseKX61kFiIXh9Fk@z>

> diff --git a/nixos/tests/systemd-initrd-luks-pkcs11.nix b/nixos/tests/systemd-initrd-luks-pkcs11.nix
> @@ -0,0 +1,184 @@
> [...]
> +
> +  # Allow the test node to set nixpkgs.overlays for the vmTools workaround.
> +  node.pkgsReadOnly = false;
> +
> +  nodes.machine =
> +    { pkgs, ... }:
> +    {
> +      # Temporary workaround: vmTools.initrdUtils omits libz.so.1. The disk

Why and where do you need libz.so.1? Is there another issue / PR tracking the underlying issue?
