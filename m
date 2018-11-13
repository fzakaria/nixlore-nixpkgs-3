From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Tue, 13 Nov 2018 16:24:38 +0000
Message-ID: <47684.rc233118168@nixpkgs.nixlore.dev>
In-Reply-To: <47684.rc233032572@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev> <47684.rc233032572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#discussion_r233118168
X-GitHub-Login: matthewbauer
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

I'm just saying to get rid of extraConfigurations in this file but define it testing.nix by appending to the "configurations" list here:

https://github.com/NixOS/nixpkgs/pull/47684/files#diff-4f17a8db1c53e375c043d58e86ec205cR172
