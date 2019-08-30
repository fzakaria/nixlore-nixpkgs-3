From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-cli: init at 0.2.0
Date: Fri, 30 Aug 2019 08:29:34 +0000
Message-ID: <67680.rc319409527@nixpkgs.nixlore.dev>
In-Reply-To: <67680.patch.11ec70c0ff30@nixpkgs.nixlore.dev>
References: <67680@nixpkgs.nixlore.dev> <67680.patch.11ec70c0ff30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67680#discussion_r319409527
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hydra-cli/default.nix b/pkgs/development/tools/misc/hydra-cli/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "nlewo";
> +    repo = "hydra-cli";
> +    rev = "v${version}";
> +    sha256 = "1jdlmc45hwblcxs6hvy3gi2dr7qyzs1sg5zr26jrpxrbvqqzrdhc";
> +  };
> +
> +  cargoSha256 = "0dqj2pdqfbgg8r3h2s07p3m9zgl9xl4vislbqs6a0f1ahrczlda5";
> +

```suggestion
buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
```

Looks like this fails on darwin, please see the checks.

```
  = note: ld: framework not found Security
          clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```
