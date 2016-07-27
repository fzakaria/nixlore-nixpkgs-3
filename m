From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack overflow caused by `nixpkgs/.git/` directory
Date: Wed, 27 Jul 2016 08:51:12 +0000
Message-ID: <16570.c235526203@nixpkgs.nixlore.dev>
In-Reply-To: <16570@nixpkgs.nixlore.dev>
References: <16570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16570#issuecomment-235526203
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz:

> Would really appreciate if you kept a copy of this the git repo in that state until we've sorted that out :-)

Yes, I have a copy :-)

> Could you post the error with --show-trace ?
```
$ nixos-rebuild -I nixpkgs=. build --show-trace
building Nix...
building the system configuration...
trace: warning: The option `nix.useChroot' defined in `/etc/nixos/modules/base-small.nix' has been renamed to `nix.useSandbox'.
error: stack overflow (possible infinite recursion)
```
> Is that line the very last line of packed-refs by any chance? Is there a trailing \n ?

Nope, it's somewhere in the middle:
```
$ grep -C2 tmp-unstable .git/packed-refs 
b9fa0cf83c3aaa8a2d251412c80e8dba66f2f563 refs/heads/release-16.03
92099db6f7471e32b4054dc19cf215d5f77072f1 refs/heads/release16.03
6f893694401fa3048eed94c865ed3f0038deac44 refs/heads/tmp-unstable
8e06768779c868f64d92e641320a326c11d09a30 refs/remotes/bjornfor/add-opencv-examples
ef9db6a50a823ecf988358a3c57d5a990b4c5b86 refs/remotes/bjornfor/avr-stuff
```
Yes, `.git/packed-refs` ends with a newline / linefeed / \n / 0x0a:
```
$ tail -3 .git/packed-refs 
197f6c6c4ce0c284afa437130f096d4ab7f755f1 refs/tags/last-glibc-2.13
b62961af30e235654c6972aa89f57fbbb32d91da refs/tags/release-16.03-start
^1f89aa6c7f2f16c8c0834cfa65b8484fecd72af3

$ tail -3 .git/packed-refs | hexdump -C
[...snipped...]
00000070  2f 74 61 67 73 2f 72 65  6c 65 61 73 65 2d 31 36  |/tags/release-16|
00000080  2e 30 33 2d 73 74 61 72  74 0a 5e 31 66 38 39 61  |.03-start.^1f89a|
00000090  61 36 63 37 66 32 66 31  36 63 38 63 30 38 33 34  |a6c7f2f16c8c0834|
000000a0  63 66 61 36 35 62 38 34  38 34 66 65 63 64 37 32  |cfa65b8484fecd72|
000000b0  61 66 33 0a                                       |af3.|
000000b4
```
> Also do you have the file .git/refs/heads/tmp-unstable and if so what is its contents?
```
$ cat .git/refs/heads/tmp-unstable
cat: .git/refs/heads/tmp-unstable: No such file or directory
```
I know you didn't ask for this, but just in case it's useful:
```
$ find .git/ -name "tmp-unstable"
.git/logs/refs/heads/tmp-unstable

$ cat .git/logs/refs/heads/tmp-unstable
0000000000000000000000000000000000000000 6f893694401fa3048eed94c865ed3f0038deac44 Bjørn Forsman <bjorn.forsman@gmail.com> 1468936904 +0200 branch: Created from 6f89369
6f893694401fa3048eed94c865ed3f0038deac44 6f893694401fa3048eed94c865ed3f0038deac44 Bjørn Forsman <bjorn.forsman@gmail.com> 1468961987 +0200 Branch: renamed refs/heads/tmp to refs/heads/tmp-unstable
```
