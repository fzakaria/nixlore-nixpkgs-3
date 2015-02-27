From: "jml" <jml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building mongodb-2.6.6 fails on OS X
Date: Fri, 27 Feb 2015 22:41:25 +0000
Message-ID: <5885.c76486399@nixpkgs.nixlore.dev>
In-Reply-To: <5885@nixpkgs.nixlore.dev>
References: <5885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5885#issuecomment-76486399
X-GitHub-Login: jml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same error, except while trying to build `hello`.

```
gcc -DHAVE_CONFIG_H -DEXEEXT=\"\" -I. -I..  -I../intl -I../intl -DDEPENDS_ON_LIBICONV=1 -DDEPENDS_ON_LIBINTL=1   -D_FORTIFY_SOURCE=0 -c -o careadlinkat.o careadlinkat.c
careadlinkat.c:51:13: error: use of undeclared identifier 'AT_FDCWD'
  if (fd != AT_FDCWD)
            ^
1 error generated.
make[5]: *** [careadlinkat.o] Error 1
```

I'm using the master branch of NixOS/nixpkgs, because AFAICT https://nixos.org/wiki/Nix_on_OS_X#Using_Nix_on_10.9_and_10.10 recommends using that:

```
$ git clone https://github.com/NixOS/nixpkgs.git
```

I tried building with copumpkin/pure-darwin, and that seemed to work, but `##nix-darwin` folk suggested that I _shouldn't_ be using that because it's devel and thus likely to be broken. 

Very confused.
