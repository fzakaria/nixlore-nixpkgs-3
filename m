From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnuradio: [3.7.10.1->3.7.11] [Enable Darwin support]
Date: Sat, 27 May 2017 08:25:13 +0000
Message-ID: <26144.rc118816494@nixpkgs.nixlore.dev>
In-Reply-To: <26144.patch.eadc23be8ff7@nixpkgs.nixlore.dev>
References: <26144@nixpkgs.nixlore.dev> <26144.patch.eadc23be8ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26144#discussion_r118816494
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnuradio/default.nix b/pkgs/applications/misc/gnuradio/default.nix
> @@ -45,21 +56,50 @@ stdenv.mkDerivation rec {
> [...]
> +  preCheck = ''
> +    mkdir -p $NIX_BUILD_TOP/check-phase
> +    export HOME=$NIX_BUILD_TOP/check-phase
> +    export DYLD_FRAMEWORK_PATH=/System/Library/Frameworks
> +  '';
> +
> +  # Check needs to run after install due to dependencies on nix store paths
> +  phases = [ "unpackPhase" "patchPhase" "configurePhase"  "buildPhase" "installPhase" "fixupPhase" "checkPhase" "distPhase" ];

You should be able to use the [`installCheckPhase`](http://nixos.org/nixpkgs/manual/#ssec-installCheck-phase) instead of reordering all the phases.
