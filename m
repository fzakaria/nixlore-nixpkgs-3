From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Wed, 13 May 2020 12:53:15 +0000
Message-ID: <86376.rc424412460@nixpkgs.nixlore.dev>
In-Reply-To: <86376.patch.c5f18c44b14e@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.patch.c5f18c44b14e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r424412460
X-GitHub-Login: nlewo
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

I'm not sure this should be part of the manual since my feeling is that vendoring deps is not a good practice.
