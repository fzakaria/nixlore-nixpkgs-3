From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocm-core: modernize
Date: Fri, 18 Dec 2026 01:42:00 +0000
Message-ID: <571991.rc4971758489@nixpkgs.nixlore.dev>
In-Reply-To: <571991.patch.60c9464b17ec@nixpkgs.nixlore.dev>
References: <571991@nixpkgs.nixlore.dev> <571991.patch.60c9464b17ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571991#discussion_r4971758489
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/10/rocm-cmake/default.nix b/pkgs/development/rocm-modules/10/rocm-cmake/default.nix
> @@ -18,15 +19,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    nativeBuildInputs = [ cmake ];
>  
>    buildInputs = [ rocm-core ];
>  
> -  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
> +  passthru = {
> +    updateScript = rocmUpdateScript { inherit finalAttrs; };
> +    tests.cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };

Out of curiosity: would this be added to ~every package with cmake involved?
