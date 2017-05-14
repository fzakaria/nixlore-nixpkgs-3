From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 depends on ld at run-time
Date: Sun, 14 May 2017 17:17:40 +0000
Message-ID: <25763.c301326508@nixpkgs.nixlore.dev>
In-Reply-To: <25763@nixpkgs.nixlore.dev>
References: <25763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25763#issuecomment-301326508
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example, it will return find_library('c') == "libc.so.6", which (I guess) a small shell script wouldn't do.

```
IFS=: for d in $LD_LIBRARY_PATH; do
  n="$d/lib$name.so";
  if test -e "$n"; then
    readlink -f "$n";
    break; 
  fi;
done
```
will actually be close enough.
