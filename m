From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error in texlive-combined-2016
Date: Thu, 20 Apr 2017 15:21:45 +0000
Message-ID: <25061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25061
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to build `pkgs.texlive.combined.scheme-medium`, I get the following output:
```
nix-build
these derivations will be built:
  /nix/store/c52c73h9g3yqyhglvyafch6llzykzgc4-texlive-dvisvgm.bin-2016.drv
  /nix/store/pf8423inffania0nbzbl85x5ih9i8a84-texlive-dvipng.bin-2016.drv
  /nix/store/syly1fzgpas0lmbjrilkldcxnsb383p1-texlive-bibtex-x.bin-2016.drv
  /nix/store/4mdkzj7x413siq784bswzwx3j6w6pj2v-texlive-combined-2016.drv
  /nix/store/zxcwf0v8sssyq5g4pjkpmgssb98xnmkx-texlive-xindy.bin-2016.drv
  /nix/store/1k52a1ss0sli1vfazw3slav1si90k61n-texlive-combined-medium-2016.drv
building path(s) ‘/nix/store/9c2dd12b1n3v85va6f8qvzkz7ll5s24a-texlive-bibtex-x.bin-2016’
building path(s) ‘/nix/store/s8c6r2idiiq2m76ijkghxiqkp61442bv-texlive-dvipng.bin-2016’
building path(s) ‘/nix/store/k9f8syh1gkyf6r2h5p969xp9rb8yr7ly-texlive-dvisvgm.bin-2016’
building path(s) ‘/nix/store/wvh0wn30a54aa204xh0nspnxk3lv824a-texlive-combined-2016’
unpacking sources
unpacking source archive /nix/store/w0iflrjsl6ssqi4d4ml9jvnyyacwb62c-texlive-20160523b-source.tar.xz
unpacking sources
unpacking source archive /nix/store/w0iflrjsl6ssqi4d4ml9jvnyyacwb62c-texlive-20160523b-source.tar.xz
created 22 symlinks in user environment
unpacking sources
unpacking source archive /nix/store/w0iflrjsl6ssqi4d4ml9jvnyyacwb62c-texlive-20160523b-source.tar.xz
rm: cannot remove 'texlinks.sh': No such file or directory
Hmm...  Looks like a unified diff to me...
patching file texlinks.sh
Using Plan A...
Hunk #1 FAILED at 157.
patch: **** Can't reopen file texlinks.sh : No such file or directory
builder for ‘/nix/store/4mdkzj7x413siq784bswzwx3j6w6pj2v-texlive-combined-2016.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/zxcwf0v8sssyq5g4pjkpmgssb98xnmkx-texlive-xindy.bin-2016.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/1k52a1ss0sli1vfazw3slav1si90k61n-texlive-combined-medium-2016.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/1k52a1ss0sli1vfazw3slav1si90k61n-texlive-combined-medium-2016.drv’ failed
```# steps to reproduce
Create a file called `default.nix` containing the following:
```
let 
  pkgs = import <nixpkgs> {};
in
  pkgs.texlive.combined.scheme-medium
```
and then run `nix-build`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25061
