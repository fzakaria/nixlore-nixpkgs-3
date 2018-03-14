From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Wed, 14 Mar 2018 17:43:33 +0000
Message-ID: <28029.rc174549740@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc172693742@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc172693742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r174549740
X-GitHub-Login: cstrahan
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

@dtzWill Yeah. Per the docs:

> When not performing substring expansion, using the form described below (e.g., ‘:-’), Bash tests for a parameter that is unset or null. Omitting the colon results in a test only for a parameter that is unset. Put another way, if the colon is included, the operator tests for both parameter’s existence and that its value is not null; if the colon is omitted, the operator tests only for existence.

https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html#Shell-Parameter-Expansion
