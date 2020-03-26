From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Fix ETag patch to ignore realpath(3) error
Date: Thu, 26 Mar 2020 19:57:35 +0000
Message-ID: <80671.c604652819@nixpkgs.nixlore.dev>
In-Reply-To: <80671@nixpkgs.nixlore.dev>
References: <80671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80671#issuecomment-604652819
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I mostly wondered how reliable is null termination in the exact PATH_MAX case

Even if we do not pass `NULL` (POSIX.1-2008, [realpath, see issue 7](https://pubs.opengroup.org/onlinepubs/9699919799/functions/realpath.html)), the null-termination needs to occur, otherwise it's a bug in the C library, see below.

> Should we check any other libc? Is Darwin libc inside the open part?

It seems so and while the [implementation](https://opensource.apple.com/source/Libc/Libc-1353.11.2/stdlib/FreeBSD/realpath.c.auto.html) has a few more indirections, the behaviour in this regard is the same.

Since this is also specified in [POSIX](https://pubs.opengroup.org/onlinepubs/9699919799/functions/realpath.html) I'd consider it to be a bug of the C library implementation if we do **not** get a null-terminated string.

To also make sure that this is **really** the case, I made a small test:
```nix
{ pkgs ? import <nixpkgs> {}, lib ? pkgs.lib }:

pkgs.runCommandLocal "test" {
  nativeBuildInputs = lib.singleton (pkgs.writers.writeCBin "testrpath" {} ''
    #include <stdlib.h>
    #include <stdio.h>
    #include <string.h>
    #include <limits.h>

    int main(int argc, char **argv) {
      char buf[PATH_MAX];
      if (argc != 2) return EXIT_FAILURE;
      if (realpath(argv[1], buf) == NULL) {
        perror("realpath");
        return EXIT_FAILURE;
      }
      printf("PATH_MAX: %u; len: %zu\n", PATH_MAX, strlen(buf));
      return EXIT_SUCCESS;
    }
  '');
} ''
  root="$(for i in $(seq 2040); do echo -n a/; done)"
  mkdir -p "$root"
  fname=b
  touch "$root$fname"
  while testrpath "$root$fname"; do
    fname="''${fname}b"
    (cd "$root" && touch "$fname")
  done
''
```
Output:
```
PATH_MAX: 4096; len: 4088
PATH_MAX: 4096; len: 4089
PATH_MAX: 4096; len: 4090
PATH_MAX: 4096; len: 4091
PATH_MAX: 4096; len: 4092
PATH_MAX: 4096; len: 4093
PATH_MAX: 4096; len: 4094
PATH_MAX: 4096; len: 4095
realpath: File name too long
```
