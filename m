From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenfetch: fix darwin execution
Date: Sun, 19 Nov 2017 10:20:48 +0000
Message-ID: <31814.rc151860412@nixpkgs.nixlore.dev>
In-Reply-To: <31814.patch.11379283f1a3@nixpkgs.nixlore.dev>
References: <31814@nixpkgs.nixlore.dev> <31814.patch.11379283f1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31814#discussion_r151860412
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/screenfetch/default.nix b/pkgs/tools/misc/screenfetch/default.nix
> @@ -21,13 +22,22 @@ stdenv.mkDerivation {
>      # Fix all of the depedencies of screenfetch
>      patchShebangs $out/bin/screenfetch
>      wrapProgram "$out/bin/screenfetch" \
> -      --set PATH ${stdenv.lib.makeBinPath [
> -        coreutils gawk procps gnused findutils xdpyinfo
> -        xprop gnugrep ncurses bc
> -      ]}
> +      --set PATH ${lib.makeBinPath ([

Using `--suffix` will prefix PATH instead of overriding it, then the wrapper won't need things like coreutils that are always available.
