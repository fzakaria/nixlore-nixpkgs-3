From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caprice32: 4.5.0 -> 4.6.0
Date: Sat, 14 Mar 2020 17:03:50 +0000
Message-ID: <82586.rc392603152@nixpkgs.nixlore.dev>
In-Reply-To: <82586.patch.e4c6e3503cf4@nixpkgs.nixlore.dev>
References: <82586@nixpkgs.nixlore.dev> <82586.patch.e4c6e3503cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82586#discussion_r392603152
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/caprice32/default.nix b/pkgs/misc/emulators/caprice32/default.nix
> @@ -1,29 +1,47 @@
> [...]
>    buildInputs = [ libpng SDL freetype zlib ];
>  
> -  #fix GIT_HASH avoid depend on git 
> -  makeFlags = [ "GIT_HASH=${src.rev}" "DESTDIR=$(out)" "prefix=/"];
> +  makeFlags = [
> +    "APP_PATH=${placeholder ''out''}/share/caprice32/"
> +    "RELEASE=1"
> +    "DESTDIR=${placeholder ''out''}"

These can just be normal strings.

```suggestion
    "DESTDIR=${placeholder "out"}"
```
