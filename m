From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli: init at 0.2.51
Date: Fri, 30 Aug 2019 08:33:10 +0000
Message-ID: <67722.rc319410908@nixpkgs.nixlore.dev>
In-Reply-To: <67722.patch.9bffa5a6a53b@nixpkgs.nixlore.dev>
References: <67722@nixpkgs.nixlore.dev> <67722.patch.9bffa5a6a53b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67722#discussion_r319410908
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wasm-bindgen-cli/default.nix b/pkgs/development/tools/wasm-bindgen-cli/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rustwasm";
> +    repo = "wasm-bindgen";
> +    rev = version;
> +    sha256 = "1axlp4qa2fi79giqwcq105qb9n0znfmknrmnqxy6vdzqzgfszqfq";
> +  };
> +
> +  buildInputs = [ openssl ];

Fails to build on darwin:

```
"Security" "-lSystem" "-lresolv" "-lc" "-lm"
  = note: ld: framework not found Security
          clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
error: aborting due to previous error
```

```suggestion
  buildInputs = [ openssl ] ++ stdenv.lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
```
