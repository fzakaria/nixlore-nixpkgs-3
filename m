From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Wed, 28 Oct 2026 12:38:40 +0000
Message-ID: <578640.rc4400628738@nixpkgs.nixlore.dev>
In-Reply-To: <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4400628738
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261028123840.55UpLXxsTLlap42wcXSI1EbVscpiu4FJrclhpRu9fXQ@z>

> diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
> @@ -0,0 +1,156 @@
> [...]
> +  go,
> +  cacert,
> +  gitMinimal,
> +  lib,
> +  stdenv,
> +}:
> +
> +lib.fetchers.withNormalizedHash { } (

[Blocker]

This is a compatibility layer for fetchers to support legacy hash arguments.
This is a new fetcher, which doesn't have any legacy hash argument to support.
Use `hash` instead.
