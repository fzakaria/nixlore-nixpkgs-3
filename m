From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Fri, 01 Mar 2019 17:48:01 +0000
Message-ID: <56555.rc261696844@nixpkgs.nixlore.dev>
In-Reply-To: <56555.rc261470114@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.rc261470114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r261696844
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -295,6 +295,11 @@ stdenv.mkDerivation {
>        hardening_unsupported_flags+=" stackprotector fortify pie pic"
>      ''
>  
> +    + optionalString targetPlatform.isWasm ''
> +      echo "--allow-undefined --no-entry" >> $out/nix-support/cc-ldflags

Yeah this may only be needed for compiler-rt. It complains about missing _start symbols otherwise.
