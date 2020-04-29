From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Wed, 29 Apr 2020 18:21:10 +0000
Message-ID: <85930.rc417519509@nixpkgs.nixlore.dev>
In-Reply-To: <85930.rc415110519@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev> <85930.rc415110519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#discussion_r417519509
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/default.nix b/pkgs/development/dotnet-modules/python-language-server/default.nix
> @@ -59,11 +59,11 @@ stdenv.mkDerivation {
> [...]
>      description = "Microsoft Language Server for Python";
>      homepage = "https://github.com/microsoft/python-language-server";
> -    license = stdenv.lib.licenses.asl20;
> -    maintainers = with stdenv.lib.maintainers; [ thomasjm ];
> -    platforms = with stdenv.lib.platforms; linux;
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ thomasjm ];
> +    platforms = platforms.linux;

It's either `platforms = [ "x86_64-linux" ];` or `platforms = platforms.x86_64;`, where the latter consists of:

```
[ "x86_64-cygwin" "x86_64-freebsd" "x86_64-linux" "x86_64-netbsd" "x86_64-openbsd" "x86_64-solaris" "x86_64-darwin" "x86_64-windows" "x86_64-none" "x86_64-genode" ]
```
