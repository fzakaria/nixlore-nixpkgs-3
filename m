From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add darwin support
Date: Mon, 28 May 2018 03:58:39 +0000
Message-ID: <40990.rc191106859@nixpkgs.nixlore.dev>
In-Reply-To: <40990.rc190247932@nixpkgs.nixlore.dev>
References: <40990@nixpkgs.nixlore.dev> <40990.rc190247932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40990#discussion_r191106859
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -25,21 +27,52 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = lib.optionals (stdenv.hostPlatform.isDarwin) [ ./darwin.patch ] ++ lib.optionals (enableNixHacks) [ ./nix-hacks.patch ];
>  
>    # Bazel expects several utils to be available in Bash even without PATH. Hence this hack.
>  
> -  customBash = writeScriptBin "bash" ''
> -    #!${stdenv.shell}
> -    PATH="$PATH:${lib.makeBinPath [ coreutils ]}" exec ${bash}/bin/bash "$@"
> +  customBash = writeCBin "bash" ''

Here's a simple repro:

`mybash`:
```
#!/bin/bash

exec /bin/bash "$@"
```
`u.sh`:
```
#!/Users/uri/github/NixOS/nixpkgs/mybash

echo $BASH_VERSION
```
```
$ which bash; bash --version
/Users/uri/homebrew/bin/bash
GNU bash, version 4.4.19(1)-release (x86_64-apple-darwin17.4.0)
Copyright (C) 2016 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>

This is free software; you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
$ which sh; sh --version
/bin/sh
GNU bash, version 3.2.57(1)-release (x86_64-apple-darwin17)
Copyright (C) 2007 Free Software Foundation, Inc.

# executing u.sh directly uses mybash as expected
$ ./u.sh
4.4.19(1)-release

# executing u.sh through sandbox-exec uses /bin/sh
$ sandbox-exec -p "(version 1) (allow default)" $PWD/u.sh
3.2.57(1)-release
```
