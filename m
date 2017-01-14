From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 00:55:41 +0000
Message-ID: <21268.rc96101811@nixpkgs.nixlore.dev>
In-Reply-To: <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96101811
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -9,8 +9,40 @@
> [...]
> +  # string (e.g.,`i686-linux') identifying the most import attributes of the
> +  # build platform, and `platform` a set of other details.
> +  buildPlatform
> +
> +, # The platform on which packages run.
> +  hostPlatform
> +
> +, # The platform which build tools (especially compilers) build for in this stage,

How do we handle build tools that need access to `hostPlatform` packages? e.g. when building a cross-compiler (to iOS at least) ghc wants the *target* libiconv at build time.
