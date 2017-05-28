From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnuradio: [3.7.10.1->3.7.11] [Enable Darwin support]
Date: Sun, 28 May 2017 04:09:06 +0000
Message-ID: <26144.rc118832692@nixpkgs.nixlore.dev>
In-Reply-To: <26144.rc118816494@nixpkgs.nixlore.dev>
References: <26144@nixpkgs.nixlore.dev> <26144.rc118816494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26144#discussion_r118832692
X-GitHub-Login: lukeadams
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

👍  
I didn't even see that phase! fixed
