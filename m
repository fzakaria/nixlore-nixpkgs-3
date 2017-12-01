From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 01 Dec 2017 08:19:29 +0000
Message-ID: <31150.rc154287998@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc154073612@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc154073612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r154287998
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,378 @@
> [...]
> +          rustcOpts = (if release then "-C opt-level=3" else "-C debuginfo=2");
> +          rustcMeta = "-C metadata=${metadata} -C extra-filename=-${metadata}";
> +          version_ = lib.splitString "-" crateVersion;
> +          versionPre = if lib.tail version_ == [] then "" else builtins.elemAt version_ 1;
> +          version = lib.splitString "." (lib.head version_);
> +          authors = lib.concatStringsSep ":" crateAuthors;
> +      in ''
> +      norm=""

I tend to agree, but the shell script uses lots of parameters that are nix variables, and some parts are even of the form `${optionalString …}`. I guess the way to separate that script would be to create bash functions, but these are harder to read and get right than the Nix code we currently use.

Since I've never done it before, this might as well come from a big misunderstanding of what you meant, so please correct me if I'm wrong.
