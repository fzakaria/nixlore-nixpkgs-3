From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 03 Nov 2017 16:31:27 +0000
Message-ID: <31150.rc148832329@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r148832329
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,270 @@
> [...]
> +              deps + (if dep.crateType == "lib" then
> +                 " --extern ${extern}=${dep.out}/lib${extern}-${dep.metadata}.rlib"
> +              else
> +                 " --extern ${extern}=${dep.out}/lib${extern}-${dep.metadata}.so")
> +            ) "" dependencies;
> +          optLevel = if release then 3 else 0;
> +          rustcOpts = (if release then "-C opt-level=3" else "-C debuginfo=2");
> +          rustcMeta = "-C metadata=" + metadata + " -C extra-filename=-" + metadata;

```nix
rustcMeta = "-C metadata=${metadata} -C extra-filename=-${metadata}";
```
