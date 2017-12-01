From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 01 Dec 2017 18:08:33 +0000
Message-ID: <31150.rc154409833@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc154073612@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc154073612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r154409833
X-GitHub-Login: boxofrox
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

Okay.  Initial patch is drafted.  The resulting `rust-utils.nix` \[[1]()] and shell script \[[2]()] are available for viewing.

\[1]: https://nest.pijul.com/boxofrox/nix-rust:master/8ce71bef4766c2439602
\[2]: https://nest.pijul.com/boxofrox/nix-rust:master/289f899c9c9f6d041d

Or if nest is down, here's a gist \[[3](https://gist.github.com/boxofrox/7285293d9a552dbf98c421f41838e7ea)] with the two files.

\[3]: https://gist.github.com/boxofrox/7285293d9a552dbf98c421f41838e7ea
