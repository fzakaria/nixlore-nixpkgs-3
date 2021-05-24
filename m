From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrapper machinery should produce a tiny compiled binary
Date: Mon, 24 May 2021 18:23:29 +0000
Message-ID: <23018.c847241374@nixpkgs.nixlore.dev>
In-Reply-To: <23018@nixpkgs.nixlore.dev>
References: <23018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23018#issuecomment-847241374
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we can use execv instead (which might also be slightly more efficient than system, since it replaces the process instead of creating a subprocess). Also, less code = less potential bugs.
```c
#include <unistd.h>

const char* DOCS = "Behaves like: \nexec \"" EXECUTABLE "\" \"$@\"\n"
"Why does this exist? On MacOS, shebangs can't point at scripts. "
"We can put this binary in the shebang instead.";

int main(int argc, char** argv) {
    argv[0] = EXECUTABLE;
    return execv(EXECUTABLE, argv);
}
```
