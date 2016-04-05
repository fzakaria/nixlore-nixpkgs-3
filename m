From: "reltuk" <reltuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Fix gradle on Linux to find libstdc++.so.6 reference.
Date: Tue, 05 Apr 2016 00:02:59 +0000
Message-ID: <14454.c205551953@nixpkgs.nixlore.dev>
In-Reply-To: <14454@nixpkgs.nixlore.dev>
References: <14454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14454#issuecomment-205551953
X-GitHub-Login: reltuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way to look at it. From within a nixpkgs checkout (with no local changes):
```
$ git checkout e5c4d29f7940f319d70fab8466873e2f119aa19a
...
$ NIX_PATH=nixpkgs="$(pwd)" nix-shell -p gradle --pure --run "gradle -g \"$(mktemp -d)\""
...
FAILURE: Build failed with an exception.

* What went wrong:
Failed to load native library 'libnative-platform.so' for Linux amd64.

* Try:
Run with --stacktrace option to get the stack trace. Run with --info or --debug option to get more log output.
$ git checkout 95afec55a2cdecec937d13bde49b9fe11ce02929
...
$ NIX_PATH=nixpkgs="$(pwd)" nix-shell -p gradle --pure --run "gradle -g \"$(mktemp -d)\""
...
Welcome to Gradle 2.12.

To run a build, run gradle <task> ...

...
```
e5c4d29f7940f319d70fab8466873e2f119aa19a is before #14326 and 95afec55a2cdecec937d13bde49b9fe11ce02929 is current master.
