From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bun: build from source
Date: Tue, 08 Dec 2026 05:29:58 +0000
Message-ID: <555390.rc4836376998@nixpkgs.nixlore.dev>
In-Reply-To: <555390.patch.f8f6f664e36b@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev> <555390.patch.f8f6f664e36b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#discussion_r4836376998
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208052958.-9ePswVxXH9vsV2_saEGdxMOosnA5VIkbqThEW5Qgdk@z>

> diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
> @@ -0,0 +1,495 @@
> [...]
> +  inherit (sources)
> +    bootstrapAssets
> +    nodeModulesHashes
> +    revision
> +    version
> +    ;
> +
> +  inherit (stdenv) buildPlatform hostPlatform;

Use this opportunity to pin down the C++ toolchain for the entire file.
```suggestion
  inherit (llvmPackages_23) clang stdenv;
  inherit (stdenv) buildPlatform hostPlatform;
```

with that you can drop `stdenv` from the input attribut list.
