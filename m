From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 01 Dec 2017 16:01:15 +0000
Message-ID: <31150.rc154380612@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc154073612@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc154073612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r154380612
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

I'm working on a patch to split the shell script into a separate file.  Not all of the shell code will transfer, but I think I can get most, and reduce the nix file to just initializing env vars, sourcing the shell script, and running a `start_build()` shell function or something.  At the very least, it'll be something concrete to review and compare.
