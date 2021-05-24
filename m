From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrapper machinery should produce a tiny compiled binary
Date: Mon, 24 May 2021 14:26:23 +0000
Message-ID: <23018.c847079681@nixpkgs.nixlore.dev>
In-Reply-To: <23018@nixpkgs.nixlore.dev>
References: <23018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23018#issuecomment-847079681
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

POC of tiny compiled binary which works on both MacOS and Linux:
```c
// wrapper.c
#include <string.h>
#include <stdlib.h>

int main(int argc, char **argv) {
    char cmd[65536];
    strcpy(cmd, "/nix/store/i46k148mi830riq4wxh49ki8qmq0731k-python3-3.9.2-env/bin/python");
    for (int i = 1; i < argc; ++i) {
        strcat(cmd, " ");
        strcat(cmd, argv[i]);
    }
    return system(cmd);
}
```
Using this in a shebang seems to work fine on both MacOS and Linux.

argv[0] is ignored, and instead we have hardcoded the path to our wrapper script. This could be made less hardcoded, through the use of a define-variable (meaning it is decided at compile-time), or through an environment variable (meaning it is decided at run-time).

Another option is to assume the script is in some folder relative to the executable. Note that we can't rely on `argv[0]` for this. Getting the path of the current executable would need platform-specific code. On Linux we can read `/proc/self/exe` to find this path. On MacOS we can use `int _NSGetExecutablePath(char *buf, uint32_t *length)`.
