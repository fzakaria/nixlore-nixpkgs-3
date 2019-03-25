From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Librem5 phone apps
Date: Mon, 25 Mar 2019 14:34:19 +0000
Message-ID: <57614.c476223657@nixpkgs.nixlore.dev>
In-Reply-To: <57614@nixpkgs.nixlore.dev>
References: <57614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57614#issuecomment-476223657
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the Ell build with a hack but now ofono fails on a linking issue:

```
/nix/store/2dfjlvp38xzkyylwpavnh61azi0d168b-binutils-2.31.1/bin/ld: src/main.o: in function `main':
main.c:(.text.startup+0x109): undefined reference to `__stop___ell_debug'
/nix/store/2dfjlvp38xzkyylwpavnh61azi0d168b-binutils-2.31.1/bin/ld: main.c:(.text.startup+0x110): undefined reference to `__start___ell_debug'
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:3444: src/ofonod] Error 1

```
