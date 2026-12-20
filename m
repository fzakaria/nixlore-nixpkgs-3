From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add LOCALE_ARCHIVE to UNSECURE_ENVVARS
Date: Sun, 20 Dec 2026 13:27:53 +0000
Message-ID: <604526.c7887548675@nixpkgs.nixlore.dev>
In-Reply-To: <604526@nixpkgs.nixlore.dev>
References: <604526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604526#issuecomment-7887548675
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies if I missed something, I haven't followed your discussions about suid in Matrix closely, but unless I'm mistaken, I don't think this fixes the problem for our security wrappers though, no? They're linked against musl, not glibc, so Skye's original proposal to do this in the C code was the correct call in my understanding.

That being said, this patch already uses `__libc_secure_getenv` which is defined as
```c
char *
__libc_secure_getenv (const char *name)
{
  return __libc_enable_secure ? NULL : getenv (name);
}
```
Quick experiment shows that this should already be enough to return NULL, at least in the patch above:
```c
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
int main(void) {
    char *x = secure_getenv("FOO");
    printf("foo: %s", x);
    return 0;
}
```
```
$ gcc test.c -o test
$ ./test 
$ env GLIBC_TUNABLES=glibc.rtld.enable_secure=1 FOO=abc ./test 
foo: (null)
$ env FOO=abc ./test
foo: abc
```
