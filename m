From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: rewrite in Rust
Date: Sat, 23 May 2020 11:09:11 +0000
Message-ID: <88517.rc429536592@nixpkgs.nixlore.dev>
In-Reply-To: <88517.patch.edaece2d26be@nixpkgs.nixlore.dev>
References: <88517@nixpkgs.nixlore.dev> <88517.patch.edaece2d26be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88517#discussion_r429536592
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/rust/src/main.rs b/nixos/modules/programs/command-not-found/rust/src/main.rs
> @@ -0,0 +1,47 @@
> [...]
> +    let packages = match query_packages(&system, program) {
> +        Ok(packages) => packages,
> +        Err(err) => {
> +            eprintln!("Failed to query package database: {}", err);
> +            exit(1);
> +        }
> +    };
> +    if packages.len() > 0 {

Clippy suggests `package.is_empty()` because it's [clearer and more explicit](https://rust-lang.github.io/rust-clippy/master/index.html#len_zero).
