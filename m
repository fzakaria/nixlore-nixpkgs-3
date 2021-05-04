From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: enable __structuredAttrs
Date: Tue, 04 May 2021 22:41:58 +0000
Message-ID: <72074.rc626155646@nixpkgs.nixlore.dev>
In-Reply-To: <72074.rc341881753@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev> <72074.rc341881753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074#discussion_r626155646
X-GitHub-Login: andersk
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

`${srcs-"${srcs[@]}"}` expands to the first element of the `srcs` array; surely that’s not the intention.

```suggestion
    if [ ${#srcs[@]} = 0 ]; then
```
