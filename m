From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Thu, 23 Jul 2020 12:08:02 +0000
Message-ID: <73077.c662969771@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-662969771
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting segfault with `libredirect` and `git --version` from different nixpkgs version:
```nix
let
  nixpkgs-newer = import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/5717d9d2f7ca0662291910c52f1d7b95b568fec2.tar.gz";
    sha256 = "17gxd2f622pyss3r6cjngdav6wzdbr31d7bqx9z2lawxg47mmk1l";
  }) {};
  nixpkgs-older = import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/b3251e04ee470c20f81e75d5a6080ba92dc7ed3f.tar.gz";
    sha256 = "0hld390gb3q055sa7j1rzxl1hzaxgagc60vrqmkk8fnfpv813g75";
  }) {};
  inherit (nixpkgs-older) git;
  inherit (nixpkgs-newer) libredirect;
in
nixpkgs-newer.runCommand "test" {
  buildInputs = [ git ];
} ''
  env LD_PRELOAD=${libredirect}/lib/libredirect.so git --version
  touch $out
''
```
More self-contained version
```nix
let
  nixpkgs-newer = import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/5717d9d2f7ca0662291910c52f1d7b95b568fec2.tar.gz";
    sha256 = "17gxd2f622pyss3r6cjngdav6wzdbr31d7bqx9z2lawxg47mmk1l";
  }) {};
  nixpkgs-older = import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/b3251e04ee470c20f81e75d5a6080ba92dc7ed3f.tar.gz";
    sha256 = "0hld390gb3q055sa7j1rzxl1hzaxgagc60vrqmkk8fnfpv813g75";
  }) {};
  inherit (nixpkgs-newer) libredirect;
  git-test-c = nixpkgs-older.writeText "git-test.c" ''
    /**
     * Taken from git source code.
     * Copyright: Git contributors
     * SPDX-License-Identifier: GPL-2.0-only
     */

    #include <errno.h>
    #include <fcntl.h>
    #include <unistd.h>

    /* if any standard file descriptor is missing open it to /dev/null */
    void sanitize_stdfds(void) {
        int fd = open("/dev/null", O_RDWR, 0);
        while (fd != -1 && fd < 2) {
            fd = dup(fd);
        }
        if (fd == -1) {
            printf("open /dev/null or dup failed");
        }
        if (fd > 2) {
            close(fd);
        }
    }

    int main(int argc, const char **argv) {
        /*
         * Always open file descriptors 0/1/2 to avoid clobbering files
         * in die().  It also avoids messing up when the pipes are dup'ed
         * onto stdin/stdout/stderr in the child processes we spawn.
         */
        sanitize_stdfds();

        return 0;
    }
  '';
  git-test = nixpkgs-older.runCommandCC "git-test" {} ''
    $CC -Wall -std=c99 -O3 ${git-test-c} -o $out
  '';
in
nixpkgs-newer.runCommandCC "test" {} ''
  env LD_PRELOAD=${libredirect}/lib/libredirect.so ${git-test}
  touch $out
''
```
