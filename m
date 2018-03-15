From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kubernetes: Patch kube-proxy for iptables 1.6.2 compatibility
Date: Thu, 15 Mar 2018 18:31:03 +0000
Message-ID: <36739.rc174887123@nixpkgs.nixlore.dev>
In-Reply-To: <36739.patch.6a7ac9f0a418@nixpkgs.nixlore.dev>
References: <36739@nixpkgs.nixlore.dev> <36739.patch.6a7ac9f0a418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36739#discussion_r174887123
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

Here is the problem, callSubTestsOnTheseSystems is expecting an attributeset of tests inside the file, but there is none. Thus this should probably be using callTestOnTheseSystems, but when I made the simple patch:

```diff
diff --git a/nixos/release.nix b/nixos/release.nix
index cc4c3e7c705..a26d4cee746 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -296,10 +296,10 @@ in rec {
   tests.kernel-copperhead = callTest tests/kernel-copperhead.nix {};
   tests.kernel-latest = callTest tests/kernel-latest.nix {};
   tests.kernel-lts = callTest tests/kernel-lts.nix {};
-  tests.kubernetes.dns = callSubTestsOnTheseSystems ["x86_64-linux"] tests/kubernetes/dns.nix {};
+  tests.kubernetes.dns = callTestOnTheseSystems ["x86_64-linux"] tests/kubernetes/dns.nix {};
   ## kubernetes.e2e should eventually replace kubernetes.rbac when it works
   #tests.kubernetes.e2e = callSubTestsOnTheseSystems ["x86_64-linux"] tests/kubernetes/e2e.nix {};
-  tests.kubernetes.rbac = callSubTestsOnTheseSystems ["x86_64-linux"] tests/kubernetes/rbac.nix {};
+  tests.kubernetes.rbac = callTestOnTheseSystems ["x86_64-linux"] tests/kubernetes/rbac.nix {};
   tests.latestKernel.login = callTest tests/login.nix { latestKernel = true; };
   tests.ldap = callTest tests/ldap.nix {};
   #tests.lightdm = callTest tests/lightdm.nix {};
```

I got:

```
grahamc@Morbo> HOME=/homeless-shelter NIX_PATH=nixpkgs=$(pwd) nix-instantiate ./nixos/release.nix -A tests.kubernetes.rbac --option restrict-eval true --option build-timeout 1800 --arg supportedSystems  '["x86_64-linux"]' --show-trace
error: while evaluating anonymous function at /home/grahamc/projects/nixpkgs/nixos/release.nix:23:8, called from /home/grahamc/projects/nixpkgs/lib/attrsets.nix:282:43:
while evaluating ‘hydraJob’ at /home/grahamc/projects/nixpkgs/lib/customisation.nix:162:14, called from /home/grahamc/projects/nixpkgs/nixos/release.nix:23:16:
while evaluating the attribute ‘system’ at /home/grahamc/projects/nixpkgs/lib/customisation.nix:167:24:
attribute ‘system’ missing, at /home/grahamc/projects/nixpkgs/lib/customisation.nix:167:10
```

and I don't have the time at this moment to debug it. Maybe you can take a look?
