From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libnatspec.x86_64-darwin can't find libiconv
Date: Sat, 21 Apr 2018 02:02:53 +0000
Message-ID: <39017.c383259325@nixpkgs.nixlore.dev>
In-Reply-To: <39017@nixpkgs.nixlore.dev>
References: <39017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39017#issuecomment-383259325
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe... does it look like it's using a custom libtool?

```
/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash ../libtool  --tag=CC   --mode=link clang -I../lib -pedantic -Wall -funsigned-char   -o test_get_charset test_get_charset-test_get_charset.o ../lib/libnatspec.la 
```
