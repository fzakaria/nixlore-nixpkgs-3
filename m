From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 03 Nov 2017 16:32:49 +0000
Message-ID: <31150.rc148832617@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r148832617
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,270 @@
> [...]
> +    name = "rust_${crate.crateName}-${crate.version}";
> +    buildInputs = [ rust ] ++ (lib.attrByPath ["buildInputs"] [] crate);
> +    dependencies = builtins.map (dep: dep rust) (lib.attrByPath ["dependencies"] [] crate);
> +
> +    complete = builtins.foldl' (comp: dep: if lib.lists.any (x: x == comp) dep.complete then comp ++ dep.complete else comp) dependencies dependencies;
> +
> +    crateFeatures = if crate ? features then
> +       builtins.foldl' (features: f: features + " --cfg feature=\\\"${f}\\\"") "" crate.features

Can be also replaced by `concatStringsSep`.
