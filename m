From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Tue, 13 Nov 2018 15:45:02 +0000
Message-ID: <47684.rc233094036@nixpkgs.nixlore.dev>
In-Reply-To: <47684.rc233032572@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev> <47684.rc233032572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#discussion_r233094036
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

In order to do so, we seem to have two options to choose from:

a. We have to change the definition of a VM test, such that a machine can be specified not only as a single module, but as a list of modules. This is unusual because it doesn't seem to work that way in other tools.
b. We wrap the user's machine in a module that imports both the user's machine and the extra configuration. This means we have to accept that the tree structure of imports gets more complicated, impacting the error messages about the modules of which the name can not be determined.

And then there's the third option, leaving the PR as is wrt `extraConfigurations` with the only downside being two extra lines of code. Also, we'll have a clear, documented method of setting default configuration in a test runner.

Yet another idea is to add a `defaults` configuration like in NixOps, to be defined by the test author, but, to be honest, I'm not sure whether that's actually a good feature. Also, it only *shifts* the above problem to a single module.
