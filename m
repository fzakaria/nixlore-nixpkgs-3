From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-setup: use `set -u`
Date: Sat, 12 Aug 2017 14:51:29 +0000
Message-ID: <28057.rc132819655@nixpkgs.nixlore.dev>
In-Reply-To: <28057.patch.81194eef45e2@nixpkgs.nixlore.dev>
References: <28057@nixpkgs.nixlore.dev> <28057.patch.81194eef45e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28057#discussion_r132819655
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -367,7 +402,9 @@ _addToCrossEnv() {
>      runHook crossEnvHook "$pkg"
>  }
>  
> +set +u
>  for i in "${crossPkgs[@]}"; do

Forgot these too.
