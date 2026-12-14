From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Mon, 14 Dec 2026 08:18:28 +0000
Message-ID: <578640.rc4909995612@nixpkgs.nixlore.dev>
In-Reply-To: <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4909995612
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214081828.FDEpL46s1uoVmj5yOloVOvSKTHTVy96zxYugU6hkkKE@z>

> diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
> @@ -0,0 +1,153 @@
> [...]
> +  gitMinimal,
> +  lib,
> +  stdenv,
> +}:
> +
> +lib.extendMkDerivation {
> +  constructDrv = stdenv.mkDerivation;
> +

```suggestion
  excludeDrvArgNames = [
    "hash"
    "deleteVendor"
    "proxyVendor"
  ];
```
By adding this and referencing them by argument rather than `finalAttrs`, we can avoid the derivation path changing for modules (or the tests) at all. That's not necessarily a blocker though, and there might? be downsides I don't know about.
