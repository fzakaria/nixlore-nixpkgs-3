From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: Refactor meta checks
Date: Sun, 02 Jul 2017 20:39:20 +0000
Message-ID: <27045.rc125192054@nixpkgs.nixlore.dev>
In-Reply-To: <27045.patch.e8e57452f4a3@nixpkgs.nixlore.dev>
References: <27045@nixpkgs.nixlore.dev> <27045.patch.e8e57452f4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27045#discussion_r125192054
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -343,37 +148,48 @@ let
> [...]
> +      # The meta attribute is passed in the resulting attribute set,
> +      # but it's not part of the actual derivation, i.e., it's not
> +      # passed to the builder and is not a dependency.  But since we
> +      # include it in the result, it *is* available to nix-env for queries.
> +      meta = { }
> +          # If the packager hasn't specified `outputsToInstall`, choose a default,
> +          # which is the name of `p.bin or p.out or p`;
> +          # if he has specified it, it will be overridden below in `// meta`.

Just write `if specified, it will be ..`.
