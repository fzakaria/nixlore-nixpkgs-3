From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple outputs for openssl
Date: Wed, 27 Apr 2016 17:09:20 +0000
Message-ID: <15011.c215151047@nixpkgs.nixlore.dev>
In-Reply-To: <15011@nixpkgs.nixlore.dev>
References: <15011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15011#issuecomment-215151047
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I'm fixing build for `siege` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/siege/default.nix). Now it fails with:

```
gcc -I/nix/store/15qighn2am7p580xwxdaqdmvhdf86x5l-openssl-1.0.2g-dev/include/openssl -I/nix/store/15qighn2am7p580xwxdaqdmvhdf86x5l-openssl-1.0.2g-dev/include -D_REENTRANT -D_POSIX_PTHREAD_SEMANTICS -W -Wall -Wunused-value -DOPENSSL_NO_KRB5 -g -O2 -o siege array.o auth.o base64.o client.o cookie.o cookies.o cfg.o creds.o crew.o data.o date.o eval.o ftp.o getopt.o getopt1.o handler.o hash.o http.o init.o load.o log.o main.o md5.o sock.o ssl.o timer.o url.o util.o version.o  -L/nix/store/15qighn2am7p580xwxdaqdmvhdf86x5l-openssl-1.0.2g-dev/lib -lpthread ../lib/joedog/.libs/libjoedog.a -ldl -lssl -lcrypto
/nix/store/4bqj6wzfq81lhqysh224lqbsi533cyin-binutils-2.26-dev/bin/ld: cannot find -lssl
/nix/store/4bqj6wzfq81lhqysh224lqbsi533cyin-binutils-2.26-dev/bin/ld: cannot find -lcrypto
collect2: error: ld returned 1 exit status
Makefile:339: recipe for target 'siege' failed
```

I figured out, that `dev` output of openssl does not contain .so libraries (`out` contains).
I've done a hack in my .nixpkgs/config:

```
{pkgs}:
let openssl_wr = pkgs.symlinkJoin "openssl-dev-out" (with pkgs; [ openssl.dev openssl.out ]);
in
{
  packageOverrides = pkgs_: with pkgs_; {
    siege_s = siege.overrideDerivation (super: rec {
      configureFlags = [ "--with-ssl=${openssl_wr}" ];
    });
  };
}
```

And now package builds
