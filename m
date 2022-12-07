From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] VM test closure checks
Date: Wed, 07 Dec 2022 19:13:46 +0000
Message-ID: <70981.rc1042586310@nixpkgs.nixlore.dev>
In-Reply-To: <70981.patch.a42d7f2897fb@nixpkgs.nixlore.dev>
References: <70981@nixpkgs.nixlore.dev> <70981.patch.a42d7f2897fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70981#discussion_r1042586310
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
> @@ -36,9 +36,15 @@ rec {
> [...]
> +          { key = "vm";
> +            documentation.nixos.enable = false;
> +            system.build.qemu = qemu;
> +            _module.args.nodes = nodes;
> +            # Ensure that NixOS configurations don't have -dev paths
> +            # or gcc.out in their closures.
> +            system.forbiddenDependencies = mkDefault "(-dev$)|(-gcc-[0-9\.]+$)|(gcc-wrapper)";
> +            system.maxClosureSize = mkDefault (1024 * 1024 * 1024);

Based on my experience with GHC, it will be the tests on ARM that run into such a check first.
Those are may be undermaintained, so they'd (wrongly) end up in the bag of tests considered flaky, so I wouldn't want to burden all tests with a (default) closure size check. Instead, we could check some key services or even just the empty NixOS on a _single_, popular `system`, such as `x86_64-linux`. (e.g. `nixosTests.empty-system-closure-size`, so the problem can be spotted at a glance)
