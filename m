From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpgme: enable python3 support
Date: Thu, 18 Oct 2018 22:08:17 +0000
Message-ID: <46304.rc226481549@nixpkgs.nixlore.dev>
In-Reply-To: <46304.patch.3902b3f4e7f7@nixpkgs.nixlore.dev>
References: <46304@nixpkgs.nixlore.dev> <46304.patch.3902b3f4e7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46304#discussion_r226481549
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -1,10 +1,10 @@
> [...]
> -, file, which
> +, file, which, ncurses
>  , autoreconfHook
>  , git
>  , texinfo
>  , qtbase ? null
> -, withPython ? false, swig2 ? null, python ? null
> +, pythonSupport ? false, swig2 ? null, python ? null

I'm not sure about this change. It obviously makes sense to stick to conventions but I'm also against backward incompatible changes that could break setups (I don't know how many users override `withPython`). I also wonder if this convention is documented somewhere (didn't find anything inside the manuals).

But `pythonSupport` is definitely used more often:
```
$ git grep withPython | wc -l
31
$ git grep pythonSupport | wc -l
89
```
