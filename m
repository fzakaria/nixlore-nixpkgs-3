From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_7: make $out/bin a link to $GOROOT/share/go/bin
Date: Mon, 10 Oct 2016 06:07:01 +0000
Message-ID: <19413.rc82546677@nixpkgs.nixlore.dev>
In-Reply-To: <19413.rc82546143@nixpkgs.nixlore.dev>
References: <19413@nixpkgs.nixlore.dev> <19413.rc82546143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19413#discussion_r82546677
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.7.nix b/pkgs/development/compilers/go/1.7.nix
> @@ -138,7 +138,7 @@ stdenv.mkDerivation rec {
>  
>    preFixup = ''
>      rm -r $out/share/go/pkg/bootstrap
> -    mv $out/share/go/bin $out/bin
> +    ln -s $out/share/go/bin $out/bin

No idea. Pinging @avnik .
