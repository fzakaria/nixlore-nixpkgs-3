From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sun, 19 Nov 2017 11:51:36 +0000
Message-ID: <31150.rc151862290@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r151862290
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,344 @@
> [...]
> +    };
> +    installPhase = installCrate crateName;
> +
> +}) {
> +  rust = pkgs.rustc;
> +  release = true;
> +  verbose = true;
> +  crateOverrides = import ./defaultCrateOverrides.nix { pkgs = pkgs; };

Can you add a `defaultCrateOverrides` packages in `all-packages.nix` instead
and use `callPackage` instead of `import`?
Then we can add a chapter in documentation, how to specify own overrides

```nix
buildRustCrate.override ({
  crateOverrides = defaultCrateOverrides // {
    my-special-crate = attr: {};
  };
})
```
