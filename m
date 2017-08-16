From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenvs: Distinguish between `extraBuildInputs` and `extraNativeBuildInputs`
Date: Wed, 16 Aug 2017 14:50:56 +0000
Message-ID: <28304.rc133472610@nixpkgs.nixlore.dev>
In-Reply-To: <28304.rc133349770@nixpkgs.nixlore.dev>
References: <28304@nixpkgs.nixlore.dev> <28304.rc133349770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28304#discussion_r133472610
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
> @@ -6,15 +6,20 @@ done
> [...]
>  echo "$preHook" >> $out/setup
>  cat "$setup" >> $out/setup
>  
>  # Allow the user to install stdenv using nix-env and get the packages
>  # in stdenv.
> -mkdir $out/nix-support
> +mkdir -p "$out/nix-support"
> +echo '# Hack to induce runtime dependencies on the default inputs' \

The nixos-tests copy the stdenv runtime closure to the vm, so it's important the runtime closure contain everything it did before.
