From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive's context program hangs on scanning of `/nix/store` dir
Date: Wed, 06 Apr 2016 11:57:53 +0000
Message-ID: <14463.c206336652@nixpkgs.nixlore.dev>
In-Reply-To: <14463@nixpkgs.nixlore.dev>
References: <14463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14463#issuecomment-206336652
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## A solution to the problem

Looking at both `nixpkgs/pkgs/tools/typesetting/tex/texlive-new/combine`'s wrapping
of tex executables:

```
export PATH="$out/bin:$out/share/texmf/scripts/texlive:${perl}/bin:$PATH"
export TEXMFCNF="$out/share/texmf/web2c"
export TEXMFDIST="$out/share/texmf"
export TEXMFSYSCONFIG="$out/share/texmf-config"
export TEXMFSYSVAR="$out/share/texmf-var"
export PERL5LIB="$out/share/texmf/scripts/texlive"
```

and at my `$out/share`
(`/nix/store/wj0wjsm8qywdkb53n1dlwnnng1ayhz01-texlive-combined-2015/share` in my case), 
for which:

```
$ ls -la
total 24
dr-xr-xr-x  6 root nixbld 4096 Dec 31  1969 .
dr-xr-xr-x  4 root nixbld 4096 Dec 31  1969 ..
dr-xr-xr-x  2 root nixbld 4096 Dec 31  1969 info
dr-xr-xr-x  2 root nixbld 4096 Dec 31  1969 man
dr-xr-xr-x 13 root nixbld 4096 Dec 31  1969 texmf
dr-xr-xr-x  3 root nixbld 4096 Dec 31  1969 texmf-var
```

and also at `$out/share/texmf/web2c/texmf.cnf`'s environement variable
order of assignment:

```
TEXMF = {$TEXMFCONFIG,$TEXMFVAR,$TEXMFHOME,!!$TEXMFSYSCONFIG,!!$TEXMFSYSVAR,!!$TEXMFLOCAL,!!$TEXMFDIST}
```

reveal that the `TEXMFCONFIG` env var is that one that is taken as the location
of the tex distro. Looking back at both the wrapper assigned value for this
variable (`export TEXMFSYSCONFIG="$out/share/texmf-config"`) and ls result
also reveal that it point to a location that doesn't exists.

So I decided to proceed to a small experiment:

```
mkdir bin
cp -rp -t ./bin /nix/store/wj0wjsm8qywdkb53n1dlwnnng1ayhz01-texlive-combined-2015/bin/*
chmod a+rw ./bin/*
for f in ./bin/*; do sed -i -e "s#/nix/store/wj0wjsm8qywdkb53n1dlwnnng1ayhz01-texlive-combined-2015/bin#$HOME/dev/cv/pandoc_resume/bin#" -e 's#texmf-config#texmf#' "$f"; done
export PATH=$PWD/bin:$PATH

# Run the previously failing program.
make pdf
```

which finally fixed the problem. Now, previously hanging `make pdf` completes its
task.

I can see two different solutions to the problem:
1. Fix `TEXMFCONFIG`'s wrapper value assignment expression to
   `export TEXMFSYSCONFIG="$out/share/texmf"` as done in the small experiment.
   
   This risk breaking other tex environments that rely on `$out/share/texmf-config`
   containing something different than `$out/share/texmf`.
2. When `$out/share/texmf-config` does not exist, create it as a symbolic link
   that points to `$out/share/texmf`.

I shall work on a pull request that fixes the problem using one of these solutions.
Meanwhile, it would be appreciate to get feedback that can steer my choice toward
one of the other.
