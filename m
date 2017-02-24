From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.fetchhg uses global /etc/mercurial/hgrc
Date: Fri, 24 Feb 2017 00:52:17 +0000
Message-ID: <23128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23128
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In particular, errors in hgrc file may result into broken builds

./test-hg.nix
```
with import <nixpkgs> {};
pkgs.stdenv.mkDerivation {
  name = "letsbreak";
  src = pkgs.fetchhg {
    url = "http://www.mercurial-scm.org/repo/hg";
    rev = "96eaefd350ae";
  };
  buildPhase = ":";
  installPhase = "touch $out";
}
```
```
$ nix-build ./test-hg.nix 
these derivations will be built:
  /nix/store/53immbyrw9gf57crzdzpncgkhvwp1dcx-hg-archive.drv
  /nix/store/r58nlsil705c8jnx7n34r45mp3g57b5v-letsbreak.drv
building path(s) ‘/nix/store/ga1c8dhjpjhpb8fbc38crnqsjyy5bk6c-hg-archive’
getting http://www.mercurial-scm.org/repo/hg (96eaefd350ae) into /nix/store/ga1c8dhjpjhpb8fbc38crnqsjyy5bk6c-hg-archive
hg: parse error at /etc/mercurial/hgrc:1: asdasdasdas
builder for ‘/nix/store/53immbyrw9gf57crzdzpncgkhvwp1dcx-hg-archive.drv’ failed with exit code 255
cannot build derivation ‘/nix/store/r58nlsil705c8jnx7n34r45mp3g57b5v-letsbreak.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/r58nlsil705c8jnx7n34r45mp3g57b5v-letsbreak.drv’ failed
```
I think, hgrc config (like, whether largefiles extensions should be enabled for the fetch) should be passed as argument to fetchhg

# sandbox on
I hoped sandboxed build should fix the issue, but I couldn't make it work
```
$ nix-build ./test-hg.nix 
these derivations will be built:
  /nix/store/87divirwqxlqdiavg00clblifk3ya1gp-hg-archive.drv
  /nix/store/x9wyq9a1bfzxdw78yxf14645iibcwvh6-letsbreak.drv
building path(s) ‘/nix/store/cazdp4nk9kbhkmhwx9bzi34jc63bpzy1-hg-archive’
getting http://www.mercurial-scm.org/repo/hg (206532700213) into /nix/store/cazdp4nk9kbhkmhwx9bzi34jc63bpzy1-hg-archive
abort: error: Name or service not known
builder for ‘/nix/store/87divirwqxlqdiavg00clblifk3ya1gp-hg-archive.drv’ failed with exit code 255
cannot build derivation ‘/nix/store/x9wyq9a1bfzxdw78yxf14645iibcwvh6-letsbreak.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/x9wyq9a1bfzxdw78yxf14645iibcwvh6-letsbreak.drv’ failed
```
## Technical details

* System: 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23128
