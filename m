From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 06 Mar 2018 23:48:01 +0000
Message-ID: <28029.rc172699480@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc172693742@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc172693742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r172699480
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

Yeah, got errors due to `role_infixes` being undefined. Happened while building `linuxHeaders`, though might have been poked due to that in combination with some other element I'm missing. But yeah, this line failed otherwise.
