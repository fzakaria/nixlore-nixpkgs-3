From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Wed, 01 Feb 2017 22:48:48 +0000
Message-ID: <21268.rc99016083@nixpkgs.nixlore.dev>
In-Reply-To: <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r99016083
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/build-wrappers.nix b/pkgs/top-level/build-wrappers.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +  gnatboot = wrapGCC-old  gnatboot-unwrapped;
> +
> +  gccgo49 = wrapCC gccgo49-unwrapped;
> +  gccgo = wrapCC gccgo-unwrapped;
> +
> +  clang_35 = wrapCC llvmPackages_35.clang;
> +  clang_34 = wrapCC llvmPackages_34.clang;

Are these linking against the headers provided with clang, or are these linking against the headers provided by gcc?
Note that gcc headers are not fully compatible with clang, because gcc supports more atomic builtins than clang, which cause compilation failures of Firefox.

https://github.com/mozilla/nixpkgs-mozilla/blob/master/release.nix#L51-L76
