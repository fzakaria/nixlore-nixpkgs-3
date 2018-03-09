From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clean up rust.md docs
Date: Fri, 09 Mar 2018 23:10:53 +0000
Message-ID: <35587.rc173591574@nixpkgs.nixlore.dev>
In-Reply-To: <35587.rc173589660@nixpkgs.nixlore.dev>
References: <35587@nixpkgs.nixlore.dev> <35587.rc173589660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35587#discussion_r173591574
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -261,6 +264,43 @@ general. A number of other parameters can be overridden:
> [...]
> +        # Some example external dependencies
> +        openssl xorg.libX11 xorg.libXtst
> +        # For `nix-shell`
> +        rustc cargo openssl pkgconfig
> +      ];
> +
> +      # Set Relevant ENV Variables
> +      PKG_CONFIG_PATH = "${openssl}/lib/pkgconfig";

I'm frankly shocked. I arrived at the need of environment variables through a highly technical process of _trial and error_ (/sarcasm). I _swear_ this didn't work before... but now it totally does.

So... I would like to have _some_ environment variable example. I'm going to do `RUST_BACKTRACE` since that is a nice to have.
