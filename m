From: "fghibellini" <fghibellini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam / steam-run: make it possible / document how to override steamrt dependencies
Date: Sat, 18 May 2019 02:14:54 +0000
Message-ID: <32881.c493640902@nixpkgs.nixlore.dev>
In-Reply-To: <32881@nixpkgs.nixlore.dev>
References: <32881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32881#issuecomment-493640902
X-GitHub-Login: fghibellini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with Dead Cells is that the `deadcells.sh` script sets `LD_LIBRARY_PATH=.`.

I managed to make it run like so:
```
$ cd ~/.local/share/Steam/steamapps/common/Dead\ Cells
$ steam-run bash
$ cat > deadcells.sh <<EOF
cat deadcells.sh
#!/bin/bash

(
  cd "$( dirname "${BASH_SOURCE[0]}" )"
  export LD_PRELOAD=
  export LD_LIBRARY_PATH=.:/lib:$LD_LIBRARY_PATH
  ./deadcells detect.hl
  ./deadcells
)
EOF
$ echo "588650" > steam_appid.txt # https://steamdb.info/app/588650/
$ ./deadcells.sh
```
Is there any way to fix this long-term ?
