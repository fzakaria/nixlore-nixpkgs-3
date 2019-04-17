From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Wed, 17 Apr 2019 04:34:05 +0000
Message-ID: <56555.rc276075891@nixpkgs.nixlore.dev>
In-Reply-To: <56555.patch.6948ffd39808@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.patch.6948ffd39808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r276075891
X-GitHub-Login: matthewbauer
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

@ericson2314 do any of these hardening flags work?
