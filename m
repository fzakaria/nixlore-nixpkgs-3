From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythia: 8.243 -> 8.301
Date: Sat, 02 Nov 2019 23:36:05 +0000
Message-ID: <72622.r310793285@nixpkgs.nixlore.dev>
In-Reply-To: <72622@nixpkgs.nixlore.dev>
References: <72622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72622#pullrequestreview-310793285
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

causes regression in sacrifice package, builds on master
```
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/bz2x0bps5ibcrlpfgjcjn1nw0mbh2x0m-sacrifice-1.0.0.drv' failed with exit code 2; last 10 log lines:
  /nix/store/9wwzgjj5819nvw9zk177ni9d6582akcs-pythia-8.301/include/Pythia8/Pythia.h:134:8: note: candidate: 'bool Pythia8::Pythia::setUserHooksPtr(Pythia8::UserHooksPtr)'
     bool setUserHooksPtr(UserHooksPtr userHooksPtrIn) {
          ^~~~~~~~~~~~~~~
  /nix/store/9wwzgjj5819nvw9zk177ni9d6582akcs-pythia-8.301/include/Pythia8/Pythia.h:134:8: note:   no known conversion for argument 1 from 'Pythia8::UserHooks*' to 'Pythia8::UserHooksPtr' {aka 'std::shared_ptr<Pythia8::UserHooks>'}
  make[2]: *** [Makefile:619: run_pythia-PythiaMain.o] Error 1
  make[2]: *** Waiting for unfinished jobs....
  make[2]: Leaving directory '/build/Sacrifice-1.0.0/src'
  make[1]: *** [Makefile:725: all-recursive] Error 1
  make[1]: Leaving directory '/build/Sacrifice-1.0.0/src'
  make: *** [Makefile:427: all-recursive] Error 1
cannot build derivation '/nix/store/52d9zh33072qi42dag5r7j0n6dj8wj2x-env.drv': 1 dependencies couldn't be built
[2 built (1 failed), 1 copied (0.4 MiB), 0.5 MiB DL]
error: build of '/nix/store/52d9zh33072qi42dag5r7j0n6dj8wj2x-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72622
1 package failed to build:
sacrifice

1 package were build:
pythia
```
