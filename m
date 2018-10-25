From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-fonts: fix on macOS
Date: Thu, 25 Oct 2018 16:23:42 +0000
Message-ID: <49085.rc228243921@nixpkgs.nixlore.dev>
In-Reply-To: <49085.rc228198224@nixpkgs.nixlore.dev>
References: <49085@nixpkgs.nixlore.dev> <49085.rc228198224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49085#discussion_r228243921
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
> @@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
>      dest=$out/share/fonts/truetype
>      mkdir -p $dest
>      find . -name "*.ttf" -exec cp -v {} $dest \;
> -    chmod -x $dest/*.ttf
> +    (cd $dest; chmod -x *.ttf)

Note that with GNU find, `+` builds command lines similarly to xargs.
