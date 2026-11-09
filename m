From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-chain: 0-unstable-2025-03-25 -> 0.0.15, fix build
Date: Mon, 09 Nov 2026 19:05:02 +0000
Message-ID: <585644.rc4516772426@nixpkgs.nixlore.dev>
In-Reply-To: <585644.patch.7dd3099f1be0@nixpkgs.nixlore.dev>
References: <585644@nixpkgs.nixlore.dev> <585644.patch.7dd3099f1be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585644#discussion_r4516772426
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109190502.ZkKrb2-voEJt_kWfOJsYZtbfkmg-SfONfjv1mC7p1uU@z>

> diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
> @@ -32,13 +33,19 @@ rustPlatform.buildRustPackage {
> [...]
> +    libgit2
>      libz
>      openssl
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace tests/pr.rs \
> +      --replace-fail '#!/bin/bash' '#!${lib.getExe bash}'

Use `patchShebangs`.
