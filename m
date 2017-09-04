From: "chrisburr" <chrisburr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-locales fails to compile and install on a prefixed nix installation.
Date: Mon, 04 Sep 2017 09:52:01 +0000
Message-ID: <15910.c326919583@nixpkgs.nixlore.dev>
In-Reply-To: <15910@nixpkgs.nixlore.dev>
References: <15910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15910#issuecomment-326919583
X-GitHub-Login: chrisburr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just ran around this issue and fixed it by editing `pkgs/development/libraries/glibc/locales.nix` to replace:
```bash
mkdir -p $TMPDIR/"${stdenv.cc.libc.out}/lib/locale"`
```
with
```bash
mkdir -p "$(cd "$TMPDIR/glibc-2.25/localedata" && I18NPATH=. GCONV_PATH="$TMPDIR/build/iconvdata" LC_ALL=C localedef --prefix="$TMPDIR" --alias-file=../intl/locale.alias -i locales/aa_DJ -c -f charmaps/UTF-8 aa_DJ.UTF-8 2>&1 | grep -oE "($TMPDIR"'/[^ :]+)')"
```
The path is 
```
$TMPDIR/$CUSTOM_PREFIX/store/$HASH-glibc-2.25/lib/locale/
```
But for some reason `$HASH` from `stdenv.cc.libc.out` is different that `localedef ` generated the locales in. I was unable to find where `$HASH` comes from so I just read it from the error message.
