From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] bun: build from source
Date: Tue, 08 Dec 2026 07:59:48 +0000
Message-ID: <555390.rc4837630704@nixpkgs.nixlore.dev>
In-Reply-To: <555390.patch.42ea5a48b6e2@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev> <555390.patch.42ea5a48b6e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#discussion_r4837630704
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208075948.MWAPds5lMhKA3m0MTkOPDRWn9--NFD7aupzMVPJpQH8@z>

> diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
> @@ -0,0 +1,495 @@
> [...]
> +    nodeModulesHashes
> +    revision
> +    version
> +    ;
> +
> +  inherit (stdenv) buildPlatform hostPlatform;
> +  inherit (hostPlatform) isDarwin isLinux isMusl;
> +  isCross = buildPlatform != hostPlatform;

```suggestion
  isCross = buildPlatform.notEquals hostPlatform;
```
