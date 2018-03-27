From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clean up rust.md docs
Date: Tue, 27 Mar 2018 21:21:18 +0000
Message-ID: <35587.rc177576325@nixpkgs.nixlore.dev>
In-Reply-To: <35587.rc177555615@nixpkgs.nixlore.dev>
References: <35587@nixpkgs.nixlore.dev> <35587.rc177555615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35587#discussion_r177576325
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

Okay, I think I will just rework the docs noting that those things are not yet supported for `nix-shell` and how to use `stdenv.mkDerivation` instead.

`nix-shell` still seems magical to me -- how does it know what things are "setup time" vs "build time" (rhetorical)? Other newbies will probably have similar questions, so I think it is a good place to admit our faults :)
