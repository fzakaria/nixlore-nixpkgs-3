From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-generate: init at 0.3.0
Date: Wed, 24 Jul 2019 19:31:34 +0000
Message-ID: <64245.rc306984336@nixpkgs.nixlore.dev>
In-Reply-To: <64245.rc306159170@nixpkgs.nixlore.dev>
References: <64245@nixpkgs.nixlore.dev> <64245.rc306159170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64245#discussion_r306984336
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-generate/default.nix b/pkgs/development/tools/rust/cargo-generate/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  buildInputs = [ openssl libiconv curl ]
> +    ++ stdenv.lib.optional stdenv.isDarwin Security;
> +
> +  # Tests depend on a valid git configuration.
> +  # Rather than doing some crazy hack and adding additional dependencies
> +  # we simply avoid them completely.
> +  doCheck = false;

I think the whole test suit will do quite some side-effects. Just adding this produces following error during build

```
---- basics::it_substitutes_projectname_in_cargo_toml stdout ----
thread 'basics::it_substitutes_projectname_in_cargo_toml' panicked at 'Unexpected failure.
code-128
stderr=```fatal: invalid date format: 1
```
command=`"git" "commit" "--message" "initial commit"`
code=128
stdout=``````
stderr=```fatal: invalid date format: 1
```
', /build/cargo-generate-0.3.0-vendor/assert_cmd/src/assert.rs:140:13
```

I'm not sure how to fix this but I can try to figure it out. Anyway I would expect there will be more issues along the way and am not sure if it's worth trying to fix all of those.
