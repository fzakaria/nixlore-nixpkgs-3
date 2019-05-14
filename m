From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.nix is not building
Date: Tue, 14 May 2019 19:24:45 +0000
Message-ID: <56106.c492375471@nixpkgs.nixlore.dev>
In-Reply-To: <56106@nixpkgs.nixlore.dev>
References: <56106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56106#issuecomment-492375471
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer with that PR applied, I get `37 out of 53 tests failed` when building `nix`, where the failures look like this:

```
running test tests/nix-copy-ssh.sh... [FAIL]
    common.sh: line 88: unshare: command not found
    + clearStore
    + echo 'clearing store...'
    clearing store...
    + chmod -R +w /build/nix-test/store
    + rm -rf /build/nix-test/store
    + mkdir /build/nix-test/store
    + rm -rf /build/nix-test/var/nix
    + mkdir /build/nix-test/var/nix
    + nix-store --init
    + clearProfiles
    + profiles=/build/nix-test/var/nix/profiles
    + rm -rf /build/nix-test/var/nix/profiles
    + clearCache
    + rm -rf /build/nix-test/binary-cache
    + remoteRoot=/build/nix-test/store2
    + chmod -R u+w /build/nix-test/store2
    chmod: cannot access '/build/nix-test/store2': No such file or directory
    + true
    + rm -rf /build/nix-test/store2
    ++ nix-build dependencies.nix
    these derivations will be built:
      /build/nix-test/store/69yfw9prhkvn1khd6l0mifiw14p4d80h-dependencies-input-2.drv
      /build/nix-test/store/vlrzazkqfjrcx1zrmkn9fn5nb6pzmvwx-dependencies-input-1.drv
      /build/nix-test/store/s6blx3nffa9dyay2m1l34dihybkmd6ww-dependencies.drv
    + outPath=
```
