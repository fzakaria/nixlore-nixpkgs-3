From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Emacs now can access all NixOS info files
Date: Wed, 15 Jul 2015 12:32:50 +0000
Message-ID: <8519.c121602356@nixpkgs.nixlore.dev>
In-Reply-To: <8519@nixpkgs.nixlore.dev>
References: <8519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8519#issuecomment-121602356
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou, I don't like that solution (and don't use it) for exactly the reasons I explained in my previous comment. That solution works for `info`, but it doesn't work for any other consumer of info pages. Personally, I run the following script as part of my `~/.bash_login`:

``` bash
#! /usr/bin/env bash

set -eu -o pipefail
shopt -s nullglob

dir="$HOME/.cache/info"
mkdir -p "$dir"

now=$(date "+%s")
if [ -f "$dir/dir" ]; then
  mtime=$(stat --format="%Y" .cache/info/dir)
else
  mtime=0
fi
let age="$now - $mtime"
if [ $age -lt 21600 ]; then
  exit 0
fi

for i in $(IFS=:; echo $INFOPATH); do
  for j in "$i/"*; do
    if [[ "$j" =~ (-[0-9]+|/dir)$ ]]; then
      : ignore this file
    else
      install-info --quiet "$j" "$dir/dir"
    fi
  done
done
```
