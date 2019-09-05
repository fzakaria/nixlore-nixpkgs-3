From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond: fix segfault
Date: Thu, 05 Sep 2019 13:55:06 +0000
Message-ID: <68127.rc321278998@nixpkgs.nixlore.dev>
In-Reply-To: <68127.patch.7b96fdf2c687@nixpkgs.nixlore.dev>
References: <68127@nixpkgs.nixlore.dev> <68127.patch.7b96fdf2c687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68127#discussion_r321278998
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
> @@ -31,6 +31,7 @@ stdenv.mkDerivation rec{
>      sed -re 's%("[$]exe" --version .*)([|\\] *$)%\1 | sed -re "s@/nix/store/[a-z0-9]{32}-@@" \2%' \
>        -i configure
>  
> +    export CFLAGS="$CFLAGS -fno-delete-null-pointer-checks"

Since there is an upstream bug filed for this, can we expect that once upstream fixes it we can remove this line? If so, I think we should add a comment referring to the upstream bug report near that line.
