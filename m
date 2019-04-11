From: "dhl" <dhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-pack: init at 0.8.1
Date: Thu, 11 Apr 2019 02:53:39 +0000
Message-ID: <58644.rc274241920@nixpkgs.nixlore.dev>
In-Reply-To: <58644.rc273183639@nixpkgs.nixlore.dev>
References: <58644@nixpkgs.nixlore.dev> <58644.rc273183639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58644#discussion_r274241920
X-GitHub-Login: dhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wasm-pack/default.nix b/pkgs/development/tools/wasm-pack/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "wasm-pack";
> +    rev = "v${version}";
> +    sha256 = "1z66m16n4r16zqmnv84a5jndr5x6mdqdq4b1wq929sablwqd2rl4";
> +  };
> +
> +  cargoSha256 = "1xdx0gjqd4zyhnp72hz88rdmgry1m7rcw2j73lh67vp08z74y54y";
> +
> +  nativeBuildInputs = [ pkgconfig openssl ];

@LnL7 After re-reading the relevant sections of nixpkgs manual and observing the build result on darwin, I think I now understand the distinction between `nativeBuildInputs` and `buildInputs`.

In my latest change, I've put `pkgconfig` into `naitveBuildInputs` and `openssl` into `buildInputs`:

```
nativeBuildInputs = [ pkgconfig ];

buildInputs = [ openssl ];
```

Thanks again for reviewing this PR and suggesting changes.

Is there more work to be done to get this PR fit for merge?
