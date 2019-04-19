From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Fri, 19 Apr 2019 01:33:10 +0000
Message-ID: <56555.rc276881749@nixpkgs.nixlore.dev>
In-Reply-To: <56555.rc276422524@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.rc276422524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r276881749
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -299,6 +299,12 @@ stdenv.mkDerivation {
>        hardening_unsupported_flags+=" stackprotector fortify pie pic"
>      ''
>  
> +    + optionalString targetPlatform.isWasm ''
> +      hardening_unsupported_flags+=" stackprotector fortify pie pic"
> +    '' + optionalString (targetPlatform.isWasm && libc != null) ''
> +      echo "--allow-undefined-file=${libc}/share/wasm32-wasi/undefined-symbols.txt" >> $out/nix-support/cc-ldflags

@matthewbauer I wouldn't be surprised if wasi-sysroot creates the required file already.
