From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tup: Let tup passthrough NIX_* env vars
Date: Mon, 29 Apr 2019 03:54:10 +0000
Message-ID: <60016.c487445541@nixpkgs.nixlore.dev>
In-Reply-To: <60016@nixpkgs.nixlore.dev>
References: <60016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60016#issuecomment-487445541
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this patch is good enough as a workaround, but I see potential issue with such wildcard-style variable inclusion.

---

Patched tup does not handle adding/removing/renaming of `NIX_*` variables.

`Tupfile`:
```
: |> env | grep '^NIX_ZZZ' > zzz.txt || true |> zzz.txt
```
Suppose I build with environment variable `$NIX_ZZZ1` first, then rename it to `$NIX_ZZZ2`.
```
$ NIX_ZZZ1=a tup zzz.txt
<omitted>
$ cat zzz.txt
NIX_ZZZ1=a
$ NIX_ZZZ2=a tup zzz.txt
<omitted>
$ cat zzz.txt
```
Expected contents of `zzz.txt` is `NIX_ZZZ2=a`, but the file is empty.

You have to remove `.tup` (as mentioned in PR description). This goes against the tup philosophy ("Nor is there a need to do a "fresh checkout" and build your software from scratch" — quote from http://gittup.org/tup/manual.html). Also, you have to clean generated files manually or using external tools (tup lacks `clean` target by design), otherwise you'll get an error on subsequent build.

Note that this isn't an issue for `$HOME` variable since tup adds it to the database even if it is unset, as `NULL` value (see `sqlite3 .tup/db '.mode insert' 'select * from var'`).
