From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/misc/cups/drivers: add brother mfcl3770cdw
Date: Mon, 06 Jan 2020 20:12:10 +0000
Message-ID: <55531.rc363462843@nixpkgs.nixlore.dev>
In-Reply-To: <55531.rc257425117@nixpkgs.nixlore.dev>
References: <55531@nixpkgs.nixlore.dev> <55531.rc257425117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55531#discussion_r363462843
X-GitHub-Login: steveej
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

I added the requested change so the dynamic-linker path is no longer hardcoded.
