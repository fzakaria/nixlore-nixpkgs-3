From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenfetch: fix darwin execution
Date: Mon, 20 Nov 2017 23:57:16 +0000
Message-ID: <31814.rc152145392@nixpkgs.nixlore.dev>
In-Reply-To: <31814.rc151860412@nixpkgs.nixlore.dev>
References: <31814@nixpkgs.nixlore.dev> <31814.rc151860412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31814#discussion_r152145392
X-GitHub-Login: matthewbauer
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

Actually I think I'll leave it as is. That way we don't have to have a separate installPhase for linux vs darwin.
