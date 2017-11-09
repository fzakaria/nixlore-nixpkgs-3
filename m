From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup: Process dependencies before dependents
Date: Thu, 09 Nov 2017 15:44:39 +0000
Message-ID: <31414.rc149999126@nixpkgs.nixlore.dev>
In-Reply-To: <31414.patch.318997605cc5@nixpkgs.nixlore.dev>
References: <31414@nixpkgs.nixlore.dev> <31414.patch.318997605cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31414#discussion_r149999126
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -359,15 +389,22 @@ if [ -z "${crossConfig:-}" ]; then
> [...]
>      done
> -
> -    declare -a nativePkgs
>      for i in ${nativeBuildInputs:-} ${defaultNativeBuildInputs:-} ${propagatedNativeBuildInputs:-}; do
>          findInputs "$i" nativePkgs propagated-native-build-inputs
>      done
> +    for i in "${nativePkgs[@]}"; do
> +        activatePackage "$i"

@orivej And here
