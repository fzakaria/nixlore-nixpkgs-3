From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 03 Nov 2017 19:47:02 +0000
Message-ID: <31150.rc148877963@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc148830282@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc148830282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r148877963
X-GitHub-Login: P-E-Meunier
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

I'm trying to do this, but I keep getting the error

```
tput: No value for $TERM and no -T specified
```

When I set a TERM to my terminal, I get instead:

```
tput: terminal attributes: No such device or address
```

The command I'm trying to use is
```
         echo "`tput setaf 2``tput bold`Building $BUILD (${libName})`tput sgr0`"
```
