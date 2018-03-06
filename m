From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 06 Mar 2018 23:17:42 +0000
Message-ID: <28029.rc172693742@nixpkgs.nixlore.dev>
In-Reply-To: <28029.patch.634c74805039@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.patch.634c74805039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r172693742
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/add-flags.sh b/pkgs/build-support/bintools-wrapper/add-flags.sh
> @@ -24,10 +24,10 @@ if [ "${NIX_BINTOOLS_WRAPPER_@infixSalt@_TARGET_TARGET:-}" ]; then
> [...]
>  
>  for var in "${var_templates_list[@]}"; do
> -    mangleVarList "$var" "${role_infixes[@]}"
> +    mangleVarList "$var" ${role_infixes[@]+"${role_infixes[@]}"}
>  done
>  for var in "${var_templates_bool[@]}"; do
> -    mangleVarBool "$var" "${role_infixes[@]}"
> +    mangleVarBool "$var" ${role_infixes[@]+"${role_infixes[@]}"}

Did you copy the `+` thing or did you find it was needed? No bash can tell the difference between empty and undefined arrays. Old bash needs your thing with `set -u` for empty and undefined alike, but new bash doesn't for empty and undefined alike.
