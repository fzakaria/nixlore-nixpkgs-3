From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: Avoid depending on gcc for the darwin build
Date: Fri, 25 Dec 2015 21:25:19 +0000
Message-ID: <11949.c167263078@nixpkgs.nixlore.dev>
In-Reply-To: <11949@nixpkgs.nixlore.dev>
References: <11949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11949#issuecomment-167263078
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It calls to "gcc" by default, if `CC` is set in the environment, then it will call that instead. Seems that CC has to be set as well as adding clang to the path.

Seems that I did not see any trouble because `gcc` can be called on my mac.

I tested things with a minimal hello world program and appending `-v` to the call of `dmd`:

```
import std.stdio;

void main() {
    writeln("Test");
}
```

Calling like this:

```
dmd -v hello.d
```

It showed this on the last line of the output:

```
gcc hello.o -o hello -m64 -L/nix/store/3a0bg0prfl3zx386kx5ginm03nmkp6l9-dmd-2.067.1/lib -lphobos2 -lpthread -lm 
```

Found the relevant piece in the `dmd` sources here: https://github.com/D-Programming-Language/dmd/blob/master/src/link.d#L448
