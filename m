From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Linking hack for macOS Sierra
Date: Fri, 21 Jul 2017 18:19:06 +0000
Message-ID: <27536.rc128828164@nixpkgs.nixlore.dev>
In-Reply-To: <27536.rc128819330@nixpkgs.nixlore.dev>
References: <27536@nixpkgs.nixlore.dev> <27536.rc128819330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27536#discussion_r128828164
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -282,8 +283,14 @@ stdenv.mkDerivation {
> [...]
> -
> -      wrap ${prefix}ld ${preWrap ./ld-wrapper.sh} ''${ld:-$ldPath/${prefix}ld}
> +    '' + (if !useMacosReexportHack then ''
> +      wrap ${prefix}ld ${./ld-wrapper.sh}
> +    '' else ''
> +      wrap ${prefix}ld ${./ld-wrapper.sh}
> +      export ldWrapper=${prefix}ld
> +      wrap ${prefix}ld-reexport-delegate ${./macos-sierra-reexport-hack.sh}

Yeah I had those messed up; fixed later.
