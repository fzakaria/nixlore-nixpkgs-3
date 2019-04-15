From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Mon, 15 Apr 2019 16:13:25 +0000
Message-ID: <56555.rc275437926@nixpkgs.nixlore.dev>
In-Reply-To: <56555.rc275133105@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.rc275133105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r275437926
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -43,9 +43,10 @@ rec {
>      isWindows      = { kernel = kernels.windows; };
>      isCygwin       = { kernel = kernels.windows; abi = abis.cygnus; };
>      isMinGW        = { kernel = kernels.windows; abi = abis.gnu; };
> +    isWasi         = { kernel = kernels.wasi; };
>  
>      isAndroid      = [ { abi = abis.android; } { abi = abis.androideabi; } ];
> -    isMusl         = with abis; map (a: { abi = a; }) [ musl musleabi musleabihf ];
> +    isMusl         = (with abis; map (a: { abi = a; }) [ musl musleabi musleabihf ]) ++ [{ kernel = kernels.wasi; }];

Good point. I don't think we need that anymore.
