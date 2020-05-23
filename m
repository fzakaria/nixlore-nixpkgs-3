From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: rewrite in Rust
Date: Sat, 23 May 2020 11:04:51 +0000
Message-ID: <88517.rc429536362@nixpkgs.nixlore.dev>
In-Reply-To: <88517.patch.edaece2d26be@nixpkgs.nixlore.dev>
References: <88517@nixpkgs.nixlore.dev> <88517.patch.edaece2d26be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88517#discussion_r429536362
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/rust/src/main.rs b/nixos/modules/programs/command-not-found/rust/src/main.rs
> @@ -0,0 +1,47 @@
> [...]
> +    Ok(pkgs)
> +}
> +
> +fn main() {
> +    let args: Vec<_> = env::args().collect();
> +    if args.len() < 2 {
> +        eprintln!("USAGE: {} PROGRAM", args[0]);
> +        exit(1);

The documentation for [exit](https://doc.rust-lang.org/std/process/fn.exit.html) advises against calling `exit` in the middle of a programm, "If a clean shutdown is needed". I don't know if we do, but I'd rather err on the side of caution :sweat_smile:. The docs also give an example pattern to work around this. Maybe use that?
