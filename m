From: "namore" <namore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: mirroring is bad
Date: Thu, 12 May 2016 09:08:06 +0000
Message-ID: <10026.c218701303@nixpkgs.nixlore.dev>
In-Reply-To: <10026@nixpkgs.nixlore.dev>
References: <10026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10026#issuecomment-218701303
X-GitHub-Login: namore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, I could not successfully use the commands in the comments and gave up trying after a while. I had the impression that they were out of date, but I may be wrong.
@sorpaas, the script I used to fix the hashes is as follows:

```
#!/bin/sh
set -u
set -e

function fh { sed -i "s/$1/$2/" pkgs.nix; }
function fh2 { sed -i "s/$1/$2/" fixedHashes.nix; }

TMP=`mktemp`
set +e
nix-env -f ~/nixpkgs --keep-going -i -A texlive.combined.scheme-full > $TMP 2>&1
cat $TMP >&2
set -e
grep '^output path.*md5 hash' $TMP |\
    awk '{ print $9 " " $7 }'|\
    sed -r 's/[‘’]//g' |\
    tee /dev/stderr |\
    while read f; do
        fh $f
    done
grep '^output path.*r:sha1 hash' $TMP |\
    awk '{ print $9 " " $7 }'|\
    sed -r 's/[‘’]//g' |\
    tee /dev/stderr |\
    while read f; do
        fh2 $f
    done
rm -f $TMP
```

I ran the script a few times until all hash related errors were resolved.
