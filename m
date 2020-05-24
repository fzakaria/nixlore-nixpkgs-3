From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: rewrite in Rust
Date: Sun, 24 May 2020 15:51:17 +0000
Message-ID: <88517.rc429649944@nixpkgs.nixlore.dev>
In-Reply-To: <88517.rc429536362@nixpkgs.nixlore.dev>
References: <88517@nixpkgs.nixlore.dev> <88517.rc429536362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88517#discussion_r429649944
X-GitHub-Login: Mic92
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

This is called from the main function. It should be safe looking at what the program is doing currently. However I will put everything into a second function just to be safe against refactoring.
