From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Mon, 20 Apr 2026 08:41:17 +0000
Message-ID: <511229.rc3109340140@nixpkgs.nixlore.dev>
In-Reply-To: <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.patch.294d3bdb0102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3109340140
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260420084117.0zSu0GP8-sH15CmVB15sVhXCZz4kZTcc42_1Tn4UOIk@z>

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1006,9 +1020,7 @@ builtins.intersectAttrs super {
>    # loc and loc-test depend on each other for testing. Break that infinite cycle:
>    loc-test = super.loc-test.override { loc = dontCheck self.loc; };
>  
> -  smtlib-backends-process = overrideCabal (drv: {
> -    testSystemDepends = (drv.testSystemDepends or [ ]) ++ [ pkgs.z3 ];
> -  }) super.smtlib-backends-process;
> +  smtlib-backends-process = addTestToolDepend pkgs.buildPackages.z3 super.smtlib-backends-process;

Test dependencies should come `pkgsHostTarget` *unless* they are used as an actual build tool, e.g. codegen. Is that the case here or is it a runtime dep? Otherwise:

```suggestion
  smtlib-backends-process = overrideCabal (drv: { testDepends = drv.testDepends or [ ] ++ [ pkgs.z3  ]; } super.smtlib-backends-process;
```
