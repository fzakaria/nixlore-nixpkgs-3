From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clean up rust.md docs
Date: Tue, 27 Mar 2018 20:45:32 +0000
Message-ID: <35587.rc177566634@nixpkgs.nixlore.dev>
In-Reply-To: <35587.rc177555615@nixpkgs.nixlore.dev>
References: <35587@nixpkgs.nixlore.dev> <35587.rc177555615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35587#discussion_r177566634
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

Hmm... it doesn't seem to work. I _swear_ I tested it -- but I was also simultaneously testing `configuration.nix`. I probably set it there and didn't use `--pure` and got confused :(

I think this all goes back to the core point: I should use `stdenv.mkDerivation` instead for shell right? I will get right on that :)
