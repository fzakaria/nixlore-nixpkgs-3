From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] t3code: 0.1.8 -> 0.1.17
Date: Tue, 01 Dec 2026 23:11:07 +0000
Message-ID: <589125.rc4762354439@nixpkgs.nixlore.dev>
In-Reply-To: <589125.patch.d5f1aa0f27b4@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev> <589125.patch.d5f1aa0f27b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125#discussion_r4762354439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201231107.GnEuD2MFxS2uxa5yCiQ6Cga9-G4_r9YClkacWQgv8Ck@z>

> diff --git a/pkgs/by-name/t3/t3code/resource-monitor.nix b/pkgs/by-name/t3/t3code/resource-monitor.nix
> @@ -9,7 +12,17 @@ rustPlatform.buildRustPackage {
> [...]
>    sourceRoot = "${t3code-unwrapped.src.name}/native/resource-monitor";
>  
> -  cargoHash = "sha256-5cmG2daM1bVOA23gjjoalbx0fEL1hmqV6WZov0sUZp8=";
> +  cargoHash = "sha256-QartZALjE2BxgfKcV3CJjtG6oSNE/Vcbz2ESx1UrRbk=";
> +
> +  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [ ps ];
> +
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''

Can we make the unconditional to notice also on linux when this no longer matches?
