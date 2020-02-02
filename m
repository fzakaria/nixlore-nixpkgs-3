From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: default unpack can unpack bzip2 as well
Date: Sun, 02 Feb 2020 22:20:17 +0000
Message-ID: <79127.rc373880119@nixpkgs.nixlore.dev>
In-Reply-To: <79127.patch.146b08fb9c0b@nixpkgs.nixlore.dev>
References: <79127@nixpkgs.nixlore.dev> <79127.patch.146b08fb9c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79127#discussion_r373880119
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -806,20 +806,17 @@ _defaultUnpack() {
> [...]
> -
>          case "$fn" in
>              *.tar.xz | *.tar.lzma | *.txz)
>                  # Don't rely on tar knowing about .xz.
>                  xz -d < "$fn" | tar xf -
>                  ;;
> -            *.tar | *.tar.* | *.tgz | *.tbz2 | *.tbz)
> +            *.tar | *.tar.* | *.tgz | *.tbz2 | *.tbz | *.bz2)

Other lines are just stylistically updating for consistency while we're here rebuilding the world; most other functions in stdenv's setup.sh don't have padding whitespace.  

A local run for me of `tar xf out.bz2` works just fine for me on NixOS, using `tar v1.32`.  Not sure if there's a reason we're excluding bz2?  It seems to be used for distribution of a bunch of the bootstrap binaries, alongside `xz`, so it seems reasonable to support it.
https://nixos.org/releases/nix/nix-2.3.2/
