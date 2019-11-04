From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: enable __structuredAttrs
Date: Mon, 04 Nov 2019 00:01:42 +0000
Message-ID: <72074.rc341881753@nixpkgs.nixlore.dev>
In-Reply-To: <72074.patch.4e944c591dcd@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev> <72074.patch.4e944c591dcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074#discussion_r341881753
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -827,7 +827,7 @@ unpackFile() {
>  unpackPhase() {
>      runHook preUnpack
>  
> -    if [ -z ${srcs+"${srcs[@]}"} ]; then
> +    if [ -z ${srcs-"${srcs[@]}"} ]; then

Intentional?
