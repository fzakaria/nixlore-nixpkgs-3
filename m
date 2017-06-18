From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 1.9.818.44-1 -> 1.10.867.38-1
Date: Sun, 18 Jun 2017 13:39:59 +0000
Message-ID: <26694.rc122591249@nixpkgs.nixlore.dev>
In-Reply-To: <26694.patch.f6763c80e187@nixpkgs.nixlore.dev>
References: <26694@nixpkgs.nixlore.dev> <26694.patch.f6763c80e187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26694#discussion_r122591249
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -85,6 +74,6 @@ in stdenv.mkDerivation rec {
>      homepage    = "https://vivaldi.com";
>      license     = licenses.unfree;
>      maintainers = with maintainers; [ otwieracz nequissimus ];
> -    platforms   = platforms.linux;
> +    platforms   = with platforms; intersectLists linux x86_64;

In fact there are a few. The idea came from searching the repository.

```
$ grep -r 'platforms.*intersectLists.*x86_64'
pkgs/applications/networking/browsers/vivaldi/default.nix:    platforms   = with platforms; intersectLists linux x86_64;
pkgs/applications/misc/robomongo/default.nix:    platforms = stdenv.lib.intersectLists stdenv.lib.platforms.linux stdenv.lib.platforms.x86_64;
pkgs/development/libraries/wiredtiger/default.nix:    platforms = intersectLists platforms.unix platforms.x86_64;
```

But I can use the literal string if you think it is better.
