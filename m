From: "ekzyis" <ekzyis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: remove IFD when withNyx is enabled, set sourceRoot in nix
Date: Wed, 23 Dec 2026 09:34:25 +0000
Message-ID: <605980.rc5030496489@nixpkgs.nixlore.dev>
In-Reply-To: <605980.patch.5330acd028b7@nixpkgs.nixlore.dev>
References: <605980@nixpkgs.nixlore.dev> <605980.patch.5330acd028b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605980#discussion_r5030496489
X-GitHub-Login: ekzyis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223093425.3kYuqYrk6DRaaw0e9sMXbb42VUIbSa86vfHMfp_YC-g@z>

> diff --git a/pkgs/tools/security/aflplusplus/nyx_mode/libnyx/libnyx.nix b/pkgs/tools/security/aflplusplus/nyx_mode/libnyx/libnyx.nix
> @@ -3,22 +3,19 @@
> [...]
>    aflplusplus,
> -  python3,
>  }:
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
> -  version = builtins.readFile (aflplusplus.src + "/nyx_mode/LIBNYX_VERSION");
> -  pname = "libnyx";
> +  name = "aftlplusplus-${aflplusplus.version}-libnyx";

Fix typo:

```suggestion
  name = "aflplusplus-${aflplusplus.version}-libnyx";
```

with suggestion regarding split:


```suggestion
  pname = "aflplusplus-libnyx";
  inherit (aflplusplus) version;
```
