From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kubernetes: Patch kube-proxy for iptables 1.6.2 compatibility
Date: Sat, 10 Mar 2018 11:55:11 +0000
Message-ID: <36739.rc173620199@nixpkgs.nixlore.dev>
In-Reply-To: <36739.patch.6a7ac9f0a418@nixpkgs.nixlore.dev>
References: <36739@nixpkgs.nixlore.dev> <36739.patch.6a7ac9f0a418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36739#discussion_r173620199
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -300,6 +300,7 @@ in rec {
>    ## kubernetes.e2e should eventually replace kubernetes.rbac when it works
>    #tests.kubernetes.e2e = callSubTestsOnTheseSystems ["x86_64-linux"] tests/kubernetes/e2e.nix {};
>    tests.kubernetes.rbac = callSubTestsOnTheseSystems ["x86_64-linux"] tests/kubernetes/rbac.nix {};
> +  tests.kubernetes = callSubTestsOnTheseSystems ["x86_64-linux"] tests/kubernetes/default.nix {};

oh, wrong merge commit.
