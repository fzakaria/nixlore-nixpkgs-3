From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Thu, 14 May 2020 04:02:06 +0000
Message-ID: <86376.rc424858100@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc424412460@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc424412460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r424858100
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
> @@ -68,12 +68,12 @@ pet = buildGoModule rec {
> [...]
> 
> -    When `null` is used as a value, the derivation won't be a
> -    fixed-output derivation but disable the build sandbox instead. This can be useful outside
> -    of nixpkgs where re-generating the modSha256 on each mod.sum changes is cumbersome,
> -    but will fail to build by Hydra, as builds with a disabled sandbox are discouraged.
> +    When `null` is used as a value, rather than fetching the dependencies
> +    and vendoring them, we use the vendoring included within the source repo.
> +    If you'd like to not have to update this field on dependency changes,

I don't agree - for the longest time vendoring deps in go was the *only* way to build safely and cleanly. If you're primarily building with nix - vendoring your deps is likely still the cleanest way to build anything (since you only need one source bundle).

To this day, if I was running a go project (and I have in the past), go generate and go build are run at commit time to ensure that all files are generated + vendored, so that you get nice stable builds. (go mod maybe replaces the vendor command, but nix apparently hates it so that's not really an option for nix users).
