From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 03 Nov 2017 16:23:13 +0000
Message-ID: <31150.rc148830282@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r148830282
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,270 @@
> [...]
> +          rustcOpts = (if release then "-C opt-level=3" else "-C debuginfo=2");
> +          rustcMeta = "-C metadata=" + metadata + " -C extra-filename=-" + metadata;
> +      in ''
> +
> +      norm="$(printf '\033[0m')" #returns to "normal"
> +      bold="$(printf '\033[0;1m')" #set bold
> +      green="$(printf '\033[0;32m')" #set red
> +      boldgreen="$(printf '\033[0;1;32m')" #set bold, and set red.

It is better use `tput` here. Otherwise it might print garbage if stdout is not a terminal.
