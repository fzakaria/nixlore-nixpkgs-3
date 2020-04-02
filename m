From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.30 libraries link to glibc-2.27
Date: Thu, 02 Apr 2020 21:46:31 +0000
Message-ID: <84043.c608107399@nixpkgs.nixlore.dev>
In-Reply-To: <84043@nixpkgs.nixlore.dev>
References: <84043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84043#issuecomment-608107399
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works because `nix-shell` puts the bin directory of `glibc-2.30-bin` into `PATH` and so the `ldd` that you run is the one from `glibc-2.30`.

```shellsession
$ git checkout 318f05f
$ which ldd
/run/current-system/sw/bin/ldd
$ readlink -f $(which ldd)
/nix/store/hblpx8x5w88igmwa4ydnsnb65s363lji-glibc-2.27-bin/bin/ldd
$ nix-shell -I nixpkgs=`pwd` -p
$$ which ldd
/nix/store/c2lx3lsqp0y5kwvwkqma8iihc7xjj1m8-glibc-2.30-bin/bin/ldd
$$ echo $PATH | tr : \\n | grep glibc
/nix/store/c2lx3lsqp0y5kwvwkqma8iihc7xjj1m8-glibc-2.30-bin/bin
/nix/store/c2lx3lsqp0y5kwvwkqma8iihc7xjj1m8-glibc-2.30-bin/bin
```
