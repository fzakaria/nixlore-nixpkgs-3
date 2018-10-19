From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpgme: enable python3 support
Date: Fri, 19 Oct 2018 06:09:41 +0000
Message-ID: <46304.rc226541382@nixpkgs.nixlore.dev>
In-Reply-To: <46304.rc226481549@nixpkgs.nixlore.dev>
References: <46304@nixpkgs.nixlore.dev> <46304.rc226481549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46304#discussion_r226541382
X-GitHub-Login: teto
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

I remember a PR to improve python docs where I suggested to add it but can't find it again. Another suggestion is https://github.com/NixOS/nixpkgs/commit/39e9de1b85f1bec437333ed684cb0dc8cfe715c8#r29184438 .
I am for changing the parameter name as my main grip with nixpkgs is its lack of consistency (across languages mainly).
People needing the python support must have been using pythonPackages.gpgme so it should impact 0 or few people. 

I am not sure quite why we need ncurses except for this command line done by gpgme.
```
configure:20006: checking consistency of all components of python development environment
configure:20032: gcc -o conftest -g -O2  -I/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/include/python3.6m  conftest.c  -L/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/lib -lpython3.6m -Xlinker -export-dynamic -lpthread -ldl -lcrypt -lncurses -lutil -lm >&5
/nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/ld: cannot find -lncurses
```
anyway I request ncurses only when python is used.
