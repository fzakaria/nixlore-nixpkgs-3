From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-setup: use `set -u`
Date: Fri, 11 Aug 2017 18:21:13 +0000
Message-ID: <28057.rc132753044@nixpkgs.nixlore.dev>
In-Reply-To: <28057.patch.81194eef45e2@nixpkgs.nixlore.dev>
References: <28057@nixpkgs.nixlore.dev> <28057.patch.81194eef45e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28057#discussion_r132753044
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -355,7 +388,9 @@ _addToNativeEnv() {
>      runHook envHook "$pkg"
>  }
>  
> -for i in "${nativePkgs[@]}"; do
> +set +u # Old bash thinks empty array == undefined array

Ah I forgot to remove this `set +u`now that I do `${nativePkgs[@]:-"${nativePkgs[@]}":-}`. Not sure this is worth restarting @globin's job for, though.
