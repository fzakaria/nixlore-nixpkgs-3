From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: kubernetes fixes
Date: Sat, 17 Mar 2018 14:43:59 +0000
Message-ID: <37218.rc175260038@nixpkgs.nixlore.dev>
In-Reply-To: <37218.patch.709b6f664e47@nixpkgs.nixlore.dev>
References: <37218@nixpkgs.nixlore.dev> <37218.patch.709b6f664e47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37218#discussion_r175260038
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -296,7 +296,10 @@ in rec {
>    tests.kernel-copperhead = callTest tests/kernel-copperhead.nix {};
>    tests.kernel-latest = callTest tests/kernel-latest.nix {};
>    tests.kernel-lts = callTest tests/kernel-lts.nix {};
> -  tests.kubernetes = callSubTestsOnTheseSystems ["x86_64-linux"] tests/kubernetes/default.nix {};
> +  tests.kubernetes.dns = callSubTestsOnTheseSystems ["x86_64-linux"] tests/kubernetes/dns.nix {};
> +  ## kubernetes.e2e should eventually replace kubernetes.rbac when it works
> +  #tests.kubernetes.e2e = callSubTestsOnTheseSystems ["x86_64-linux"] tests/kubernetes/e2e.nix {};
> +  tests.kubernetes.rbac = callSubTestsOnTheseSystems ["x86_64-linux"] tests/kubernetes/rbac.nix {};

Note callSubTestsOnTheseSystems might need `recurseForDerivations` applied to it to make this work.
