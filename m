From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: rewrite in Rust
Date: Mon, 25 May 2020 12:23:54 +0000
Message-ID: <88517.rc429906990@nixpkgs.nixlore.dev>
In-Reply-To: <88517.patch.edaece2d26be@nixpkgs.nixlore.dev>
References: <88517@nixpkgs.nixlore.dev> <88517.patch.edaece2d26be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88517#discussion_r429906990
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/rust/src/main.rs b/nixos/modules/programs/command-not-found/rust/src/main.rs
> @@ -0,0 +1,52 @@
> [...]
> +            return 1;
> +        }
> +    };
> +    if packages.is_empty() {
> +        eprintln!("{}: command not found", program);
> +    } else {
> +        let advice = if packages.len() > 1 {
> +            "It is provided by several packages. You can install it by typing on of the of following commands:"

```suggestion
            "It is provided by several packages. You can install it by typing one of the following commands:"
```
