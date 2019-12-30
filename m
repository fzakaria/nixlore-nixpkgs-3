From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden_rs: 1.9.1 -> 1.13.0
Date: Mon, 30 Dec 2019 16:15:45 +0000
Message-ID: <74927.rc362029099@nixpkgs.nixlore.dev>
In-Reply-To: <74927.patch.a14051d08c66@nixpkgs.nixlore.dev>
References: <74927@nixpkgs.nixlore.dev> <74927.patch.a14051d08c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74927#discussion_r362029099
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden_rs/default.nix b/pkgs/tools/security/bitwarden_rs/default.nix
> @@ -2,32 +2,31 @@
> [...]
>    RUSTC_BOOTSTRAP = 1;
> 
> -  cargoSha256 = "0p39gqrqdmgqhngp1qyh6jl0sp0ifj5n3bxfqafjbspb4zph3ls4";
> +  cargoSha256 = "03szl83r9mjn08mqkwah8fmzpszci8ay7ki69yx1rgv3zx7npnxk";
> +  cargoBuildFlags = [ "--features sqlite" ];
> +
> +  # FIXME: The rust check phase seems broken due to passing the flags after --.
> +  doCheck = false;

When I set `doCheck` to `true`, I currently get the following errors:

```
bitwarden_rs> error: You need to enable one DB backend. To build with previous defaults do: cargo build --features sqlite
bitwarden_rs>   --> build.rs:12:5
bitwarden_rs>    |
bitwarden_rs> 12 |     compile_error!("You need to enable one DB backend. To build with previous defaults do: cargo build --features sqlite");
bitwarden_rs>    |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
bitwarden_rs>    Compiling dotenv v0.15.0
```

Not sure if I'm misunderstanding your comment, but isn't it possible to somehow add some additional feature flags (e.g. for a default backend for testing) to the check-phase to ensure that the test builds with a db-backend?
