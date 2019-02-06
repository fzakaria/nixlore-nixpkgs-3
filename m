From: "k32" <k32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: 3.6.1 -> 3.9.0
Date: Wed, 06 Feb 2019 15:47:27 +0000
Message-ID: <54115.rc254326704@nixpkgs.nixlore.dev>
In-Reply-To: <54115.rc254290756@nixpkgs.nixlore.dev>
References: <54115@nixpkgs.nixlore.dev> <54115.rc254290756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54115#discussion_r254326704
X-GitHub-Login: k32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-rebar-deps.nix b/pkgs/development/beam-modules/fetch-rebar-deps.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation ({
> +  name = "rebar-deps-${name}-${version}";
> +
> +  phases = [ "downloadPhase" "installPhase" ];
> +
> +  downloadPhase = ''
> +    cp ${src} .
> +    HOME='.' DEBUG=1 ${rebar3}/bin/rebar3 get-deps

The current way of dealing erlang dependencies is not viable. Not only hermetic patch breaks rebar3 for everyone, but it also heavily relies on undocumented rebar3 features and file locations.

With the current approach in order to update a package one needs to

1) Ask @gleber to update hex index cache repo (note that hex index is not actually needed. it's only used to avert rebar3 errors)
2) Wait until index hash repo is merged and the derivation is updated in nixpkgs repo
3) Ping someone to run hex2nix and update hex packages in this repo. 
4) Wait again until the new PR is reviewed and merged
5) Manually convert lock file contents to the Nix expression
6) Pray that nothing doesn't have non-trivial build steps
8) Pray especially hard that no one uses rebar3 `override` feature

With the new approach every package can be maintained completely independently.
