From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caprice32: 4.5.0 -> 4.6.0
Date: Sat, 14 Mar 2020 16:41:57 +0000
Message-ID: <82586.rc392601677@nixpkgs.nixlore.dev>
In-Reply-To: <82586.rc392600419@nixpkgs.nixlore.dev>
References: <82586@nixpkgs.nixlore.dev> <82586.rc392600419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82586#discussion_r392601677
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/caprice32/default.nix b/pkgs/misc/emulators/caprice32/default.nix
> @@ -3,27 +3,31 @@
> [...]
>    buildInputs = [ libpng SDL freetype zlib ];
>  
> -  #fix GIT_HASH avoid depend on git 
> -  makeFlags = [ "GIT_HASH=${src.rev}" "DESTDIR=$(out)" "prefix=/"];
> +  makeFlags = [
> +    "APP_PATH=${placeholder ''out''}/share/caprice32/"
> +    "RELEASE=1"
> +    #"WITH_IPF=0"

was a reminder to not try to enable it to 0 since option is not functional, anyway i'll remove.
