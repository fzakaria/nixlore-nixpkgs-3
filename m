From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clean up rust.md docs
Date: Tue, 27 Mar 2018 21:47:14 +0000
Message-ID: <35587.rc177582695@nixpkgs.nixlore.dev>
In-Reply-To: <35587.rc177555615@nixpkgs.nixlore.dev>
References: <35587@nixpkgs.nixlore.dev> <35587.rc177555615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35587#discussion_r177582695
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -261,6 +264,43 @@ general. A number of other parameters can be overridden:
> [...]
> +```
> +$ nix-shell --pure
> +$ cargo build
> +$ cargo test
> +```
> +
> +Crates that have the above dependencies will still compile.
> +

Note: your example of `buildInputs = [ rust ]` gives me this:

```
error: cannot coerce a set to a string, at /nix/store/y68vv1sxb24yykccac566v4xqklnzfa2-nixos-18.03pre130932.cc4677c36ee/nixos/pkgs/stdenv/generic/make-derivation.nix:148:11
(use '--show-trace' to show detailed location information)
```

changing to `rustc cargo` works.
