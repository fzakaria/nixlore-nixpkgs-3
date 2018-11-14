From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Wed, 14 Nov 2018 14:11:57 +0000
Message-ID: <47684.rc233461926@nixpkgs.nixlore.dev>
In-Reply-To: <47684.rc233032572@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev> <47684.rc233032572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#discussion_r233461926
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
> @@ -28,7 +37,8 @@ rec {
>            ../modules/testing/test-instrumentation.nix # !!! should only get added for automated test runs
>            { key = "no-manual"; documentation.nixos.enable = false; }
>            { key = "qemu"; system.build.qemu = qemu; }
> -        ] ++ optional minimal ../modules/testing/minimal-kernel.nix;
> +        ] ++ optional minimal ../modules/testing/minimal-kernel.nix
> +          ++ extraConfigurations;

That doesn't solve it because `nixosTest` needs `makeTest` which calls `buildVirtualNetwork`, not the `runInMachine` function that you linked.
