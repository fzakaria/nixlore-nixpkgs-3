From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 17 Nov 2017 09:30:33 +0000
Message-ID: <31150.rc151637859@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r151637859
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,338 @@
> [...]
> +                 " --extern ${extern}=${dep.out}/lib${extern}-${dep.metadata}${buildPlatform.extensions.sharedLibrary}")
> +            ) dependencies);
> +          deps = makeDeps dependencies;
> +          buildDeps = makeDeps buildDependencies;
> +          optLevel = if release then 3 else 0;
> +          rustcOpts = (if release then "-C opt-level=3" else "-C debuginfo=2");
> +          rustcMeta = "-C metadata=${metadata} -C extra-filename=-${metadata}";
> +      in ''

`buildRustCrate` should also provide standard hooks in `buildPhase`:

```
  ''
    runHook preBuild
    # ...
    runHook postBuild
  '';
```
