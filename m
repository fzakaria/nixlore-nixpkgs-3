From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_build-bazel-package:_switch_hash_mode_to_?= =?utf-8?q?=E2=80=9Cflat=E2=80=9D?=
Date: Sat, 09 May 2020 02:20:13 +0000
Message-ID: <87314.rc422442355@nixpkgs.nixlore.dev>
In-Reply-To: <87314.patch.1e19cc37bd7b@nixpkgs.nixlore.dev>
References: <87314@nixpkgs.nixlore.dev> <87314.patch.1e19cc37bd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87314#discussion_r422442355
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -42,7 +42,7 @@ in stdenv.mkDerivation (fBuildAttrs // {
>    inherit name bazelFlags bazelBuildFlags bazelFetchFlags bazelTarget;
>  
>    deps = stdenv.mkDerivation (fFetchAttrs // {
> -    name = "${name}-deps";
> +    name = "${name}-deps.tar.gz";
>      inherit bazelFlags bazelBuildFlags bazelFetchFlags bazelTarget;

```suggestion
    inherit bazelFlags bazelBuildFlags bazelFetchFlags bazelTarget;
    
    impureEnvVars = lib.fetchers.proxyImpureEnvVars;
```
Since we're building a fixed output derivation fetching off the internet, the Bazel fetcher should have this like all the others do.
