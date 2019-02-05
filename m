From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hub: update to 2.8.4
Date: Tue, 05 Feb 2019 00:05:59 +0000
Message-ID: <55211.r199868707@nixpkgs.nixlore.dev>
In-Reply-To: <55211@nixpkgs.nixlore.dev>
References: <55211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55211#pullrequestreview-199868707
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks the ofBorg and my local build with sandbox enabled due to the following error:

```
go build -o bin/md2roff github.com/github/hub/md2roff-bin
error running git version: exec: "git": executable file not found in $PATH
bin/md2roff --manual="hub manual" \
        --date="01 Jan 1970" --version="hub version 2.8.4" \
        --template=./man-template.html \
        share/man/man1/*.md
touch share/man/.man-pages.stamp
groff -Wall -mtty-char -mandoc -Tutf8 -rLL=87n share/man/man1/hub.1 | col -b >share/man/man1/hub.1.txt
col: Invalid or incomplete multibyte or wide character
make: *** [Makefile:70: share/man/man1/hub.1.txt] Error 1
builder for '/nix/store/4bnw5i7dyp6f7mjqxkm0cc2jlr682h9a-hub-2.8.4.drv' failed with exit code 2
```

I assume that this is related to some changes in the build system. Feel free to ping me if you need further assistance fixing this.
