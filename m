From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Sun, 25 Sep 2022 21:55:07 +0000
Message-ID: <82131.c1257287409@nixpkgs.nixlore.dev>
In-Reply-To: <82131@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#issuecomment-1257287409
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current error:
```
rpc_scan.c: In function 'get_token':
rpc_scan.c:169:66: error: 'WUNTRACED' undeclared (first use in this function)
  169 |                                         waitpid(childpid, &stat, WUNTRACED);
      |                                                                  ^~~~~~~~~
```
I don't get this because if I go in a nix shell `WUNTRACED` is defined:
```bash
nix-shell . -A pkgsCross.x86_64-freebsd.buildPackages.freebsd.rpcgen
```
```bash
echo -e '#include <sys/wait.h>\nWUNTRACED' | $CC -E -x c - | tail
```
