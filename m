From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.unittestCheckHook: add some structural flag support
Date: Sun, 27 Dec 2026 03:18:12 +0000
Message-ID: <525430.rc5064237330@nixpkgs.nixlore.dev>
In-Reply-To: <525430.rc5063546467@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev> <525430.rc5063546467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430#discussion_r5064237330
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -126,6 +126,17 @@
> [...]
>  - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
>  
> +- `python3Packages.unittestCheckHook` recognises the following new attributes for structural flags specification:
> +  - Common:
> +    - `enabledTests` maps to `-k`.
> +    - `disabledTests` is implemented with a custom test loader.
> +  - When `dontUseUnittestDiscover == true`:
> +    - `enabledTestPaths` (required) maps to the positional arguments.

`enabledTestPaths` handles path globs in case the maintainer or the upstream would like to use path globs in these positional arguments.

Such cases are not uncommon for `pytestCheckHook`'s `enabledTestPaths` migration.

We could resolve path globs in `unittestFlags`, but I'm unsure if it's proper to do so.
