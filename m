From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond: fix segfault
Date: Thu, 05 Sep 2019 23:43:38 +0000
Message-ID: <68127.rc321528290@nixpkgs.nixlore.dev>
In-Reply-To: <68127.rc321278998@nixpkgs.nixlore.dev>
References: <68127@nixpkgs.nixlore.dev> <68127.rc321278998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68127#discussion_r321528290
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
> @@ -31,6 +31,7 @@ stdenv.mkDerivation rec{
>      sed -re 's%("[$]exe" --version .*)([|\\] *$)%\1 | sed -re "s@/nix/store/[a-z0-9]{32}-@@" \2%' \
>        -i configure
>  
> +    export CFLAGS="$CFLAGS -fno-delete-null-pointer-checks"

done.
