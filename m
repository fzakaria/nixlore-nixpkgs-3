From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: rewrite in Rust
Date: Sat, 23 May 2020 11:11:46 +0000
Message-ID: <88517.rc429536748@nixpkgs.nixlore.dev>
In-Reply-To: <88517.patch.edaece2d26be@nixpkgs.nixlore.dev>
References: <88517@nixpkgs.nixlore.dev> <88517.patch.edaece2d26be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88517#discussion_r429536748
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/rust/src/main.rs b/nixos/modules/programs/command-not-found/rust/src/main.rs
> @@ -0,0 +1,47 @@
> [...]
> +            "It is provided by several packages. You can install it by typing on of the of following commands:"
> +        } else {
> +            "You can install it by typing:"
> +        };
> +        eprintln!("The program '{}' is currently not installed. {}", program, advice);
> +        for pkg in packages {
> +            eprintln!("  nix-env -iA nixos.{}", pkg);
> +        }

```suggestion
        packages
            .iter()
            .for_each(|pkg| eprintln!("  nix-env -iA nixos.{}", pkg));
```
If you like, you can do this iterator-style. :)
Edit: but I think the for-loop is clearer.
