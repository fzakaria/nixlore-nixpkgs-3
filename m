From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-userenv: possibly map all UIDs?
Date: Tue, 20 Oct 2015 23:47:46 +0000
Message-ID: <10496.c149737098@nixpkgs.nixlore.dev>
In-Reply-To: <10496@nixpkgs.nixlore.dev>
References: <10496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10496#issuecomment-149737098
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <errno.h>
#include <fcntl.h>
#include <unistd.h>

void check_call(const char* name, int err)
{
  if (err < 0) {
    fprintf(stderr, "error during %s (%i): %s\n", name, errno, strerror(errno));
    exit(1);
  }
}

int main()
{
  check_call("chdir", chdir("test_dir"));
  check_call("fchownat", fchownat(AT_FDCWD, "test_file", 0, 0, 0));
  return 0;
}
```
(`test_dir`, `test_file` exist)

In chroot:
```
test-env-chrootenv:shlomo@abbradarbook:~/test$ ./a.out 
error during fchownat (22): Invalid argument
```
Outside:
```
 test  ./a.out
error during fchownat (1): Operation not permitted
```
I guess that's some strange behaviour of Linux kernel in user namespaces. Maybe we should ask in LKML or search more...
