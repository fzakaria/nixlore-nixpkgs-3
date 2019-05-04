From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/misc/cups/drivers: add brother mfcl3770cdw
Date: Sat, 04 May 2019 17:59:43 +0000
Message-ID: <55531.rc280990155@nixpkgs.nixlore.dev>
In-Reply-To: <55531.rc257425117@nixpkgs.nixlore.dev>
References: <55531@nixpkgs.nixlore.dev> <55531.rc257425117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55531#discussion_r280990155
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix b/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +        --replace "PRINTER =~" "PRINTER = \"${model}\"; #"
> +      wrapProgram $dir/lpd/filter_${model} \
> +        --prefix PATH : ${stdenv.lib.makeBinPath [
> +          coreutils ghostscript gnugrep gnused which
> +        ]}
> +    # need to use i686 glibc here, these are 32bit proprietary binaries
> +    interpreter=${pkgsi686Linux.glibc}/lib/ld-linux.so.2
> +    patchelf --set-interpreter "$interpreter" $dir/lpd/brmfcl3770cdwfilter

Right, inside the expression is fine I think.

I'm thinking that hardcoding the location of ld-linux, while unlikely to change, might be an issue.

Considering the following:
```
nix-instantiate --eval -E \
    'with import <nixpkgs> {}; builtins.replaceStrings ["\n"] [""] (builtins.readFile "${pkgsi686Linux.stdenv.cc}/nix-support/dynamic-linker") == "${pkgsi686Linux.glibc}/lib/ld-linux.so.2"'
```
I don't know if there is a way to derive the `dynamic-linker` file from the i686 packages set instead of hardcoding the value. While unlikely to change, I'm not particularly fond of the hardcoded value, even though a few other derivations use the same principle. I guess that using `pkgsi686.stdenv.mkDerivation` would make `$NIX_CC` the right `cc` so the file would be available to cat as described. Though I do not either if it is bad for other reasons.
