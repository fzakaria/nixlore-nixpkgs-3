From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing documentation: Override compile flags for a package
Date: Sat, 11 Feb 2017 18:06:22 +0000
Message-ID: <22668.c279164265@nixpkgs.nixlore.dev>
In-Reply-To: <22668@nixpkgs.nixlore.dev>
References: <22668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22668#issuecomment-279164265
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just does not work as I want it to:
```nix
  optimizeForThisHost = pkg:
    pkg.overrideAttrs (old: {
      makeFlags = ["-fPIC" "-O3" "-march=native"] ++ # "CFLAGS='-fPIC -O3 -march=native'" doesn't work!
        (pkgs.stdenv.lib.optionals (builtins.hasAttr "makeFlags" old)) old.makeFlags;
        # I guess is this is what you meant with the snippet above
    });
```
gets me:
```
[...]
no configure script, doing nothing
building
make flags: SHELL=/nix/store/6yvwnldl0lzkx382ci7ljbqcg0yjg5gx-bash-4.4-p5/bin/bash -fPIC -O3 -march=native   
make: invalid option -- 'a'
make: invalid option -- 'c'
make: invalid option -- '='
make: invalid option -- 'a'
GNU Make 4.2.1
Built for x86_64-pc-linux-gnu
Copyright (C) 1988-2016 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Usage: make [options] [target] ...
Options:
[...]
```
