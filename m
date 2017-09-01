From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svgbobrus: init at 2017-08-29
Date: Fri, 01 Sep 2017 12:58:11 +0000
Message-ID: <28819.rc136568627@nixpkgs.nixlore.dev>
In-Reply-To: <28819.patch.b816c49dd4b2@nixpkgs.nixlore.dev>
References: <28819@nixpkgs.nixlore.dev> <28819.patch.b816c49dd4b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28819#discussion_r136568627
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/svgbobrus/default.nix b/pkgs/applications/misc/svgbobrus/default.nix
> @@ -2,20 +2,22 @@
> [...]
> +    inherit rev;
>      sha256 = "1bbh6inrif2y8159j4y1nvnrcf3fscrhb3zrshfms4847pms42cs";
>    };
>  
>    depsSha256 = "19lrj4i6vzmf22r6xg99zcwvzjpiar8pqin1m2nvv78xzxx5yvgb";
>  
> -  sourceRoot = "${name}rus/svgbob_cli";
> +  sourceRoot = "svgbobrus-${rev}-src/svgbob_cli";

You also need to update `rustRegistry`:

```
Using rust registry from /nix/store/z01ibnk837dchls2xirjm171k2sb51f6-rustRegistry-2017-08-27
warning: custom registry support via the `registry.index` configuration is being removed, this functionality will not work in the future
    Updating registry `file:///nix/store/z01ibnk837dchls2xirjm171k2sb51f6-rustRegistry-2017-08-27`
    Updating registry `file:///nix/store/z01ibnk837dchls2xirjm171k2sb51f6-rustRegistry-2017-08-27`
error: no matching package named `svgbob` found (required by `svgbob_cli`)
location searched: registry file:///nix/store/z01ibnk837dchls2xirjm171k2sb51f6-rustRegistry-2017-08-27
version required: = 0.2.1
versions found: 0.2.0, 0.1.14, 0.1.13, ...
note: keeping build directory ‘/tmp/nix-build-svgbob-fetch.drv-5’
builder for ‘/nix/store/3c5gh2c48k56112apv3wz407dv98iq4i-svgbob-fetch.drv’ failed with exit code 101
cannot build derivation ‘/nix/store/8svy5vvhxr03a8ragj5apyjgyb2a5xyc-svgbob.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/8svy5vvhxr03a8ragj5apyjgyb2a5xyc-svgbob.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
