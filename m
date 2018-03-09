From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clean up rust.md docs
Date: Fri, 09 Mar 2018 22:51:06 +0000
Message-ID: <35587.rc173588538@nixpkgs.nixlore.dev>
In-Reply-To: <35587.rc173336147@nixpkgs.nixlore.dev>
References: <35587@nixpkgs.nixlore.dev> <35587.rc173336147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35587#discussion_r173588538
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -261,6 +264,46 @@ general. A number of other parameters can be overridden:
> [...]
> +        # Some example external dependencies
> +        openssl xorg.libX11 xorg.libXtst
> +        # For `nix-shell`
> +        rustc cargo openssl pkgconfig
> +      ];
> +
> +      # Set Relevant ENV Variables
> +      LIBRARY_PATH = "${xorg.libX11}/lib:${xorg.libXtst}/lib";

wow, you're right -- it's not. I just did a cargo clean+build without it and it worked
