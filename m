From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidndk: Fixes missing libraries for prebuilt clang
Date: Fri, 25 May 2018 15:33:22 +0000
Message-ID: <41020.rc190931393@nixpkgs.nixlore.dev>
In-Reply-To: <41020.rc190599380@nixpkgs.nixlore.dev>
References: <41020@nixpkgs.nixlore.dev> <41020.rc190599380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41020#discussion_r190931393
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/androidndk.nix b/pkgs/development/mobile/androidenv/androidndk.nix
> @@ -33,9 +33,14 @@ stdenv.mkDerivation rec {
>    in ''
>      set -x
>      mkdir -pv $out/libexec
> +    mkdir -pv $out/lib64
> +    ln -s ${ncurses.out}/lib/libncursesw.so.6 $out/lib64/libtinfo.so.5
> +    ln -s ${ncurses.out}/lib/libncurses.so.6 $out/lib64/libncurses.so.5

Fixed
