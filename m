From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bintools-wrapper puts target binaries on the build system's path
Date: Wed, 13 May 2020 07:36:30 +0000
Message-ID: <87724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87724
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When attempting to build a GCC for cross compiling from Darwin to Linux (that is, build = Darwin, host = Darwin, target = Linux), GCC's build process attempts to invoke `ldconfig` from glibc. Of course, that's an ELF binary, so the build fails.

**To Reproduce**

On Darwin:
1. Check out staging (this bug is only visible after a bug on master is fixed)
2. `nix-build . --arg crossSystem '(import ./. {}).lib.systems.examples.gnu64' -A stdenv.cc`

**Expected behavior**
GCC successfully compiles, and can be used to produce linux binaries.

**Screenshots**
Here's the relevant bit of log, I think:
```
 /nix/store/1p4z3a5k6fpvswb6hiiqzj43mavl8pi7-bash-4.4-p23/bin/bash ./libtool   --mode=install /nix/store/isghh28v3kjza1h4rpb3m93czggz4qaz-coreutils-8.31/bin/install -c   libatomic.la '/nix/store/bcxnz25rnp96sp4kv1lkfrq4qgnkb0fr-x86_64-unknown-linux-gnu-stage-final-gcc-debug-9.2.0/x86_64-unknown-linux-gnu/lib/../lib64'
libtool: install: /nix/store/isghh28v3kjza1h4rpb3m93czggz4qaz-coreutils-8.31/bin/install -c .libs/libatomic.so.1.2.0 /nix/store/bcxnz25rnp96sp4kv1lkfrq4qgnkb0fr-x86_64-unknown-linux-gnu-stage-final-gcc-debug-9.2.0/x86_64-unknown-linux-gnu/lib/../lib64/libatomic.so.1.2.0
libtool: install: (cd /nix/store/bcxnz25rnp96sp4kv1lkfrq4qgnkb0fr-x86_64-unknown-linux-gnu-stage-final-gcc-debug-9.2.0/x86_64-unknown-linux-gnu/lib/../lib64 && { ln -s -f libatomic.so.1.2.0 libatomic.so.1 || { rm -f libatomic.so.1 && ln -s libatomic.so.1.2.0 libatomic.so.1; }; })
libtool: install: (cd /nix/store/bcxnz25rnp96sp4kv1lkfrq4qgnkb0fr-x86_64-unknown-linux-gnu-stage-final-gcc-debug-9.2.0/x86_64-unknown-linux-gnu/lib/../lib64 && { ln -s -f libatomic.so.1.2.0 libatomic.so || { rm -f libatomic.so && ln -s libatomic.so.1.2.0 libatomic.so; }; })
libtool: install: /nix/store/isghh28v3kjza1h4rpb3m93czggz4qaz-coreutils-8.31/bin/install -c .libs/libatomic.lai /nix/store/bcxnz25rnp96sp4kv1lkfrq4qgnkb0fr-x86_64-unknown-linux-gnu-stage-final-gcc-debug-9.2.0/x86_64-unknown-linux-gnu/lib/../lib64/libatomic.la
libtool: install: /nix/store/isghh28v3kjza1h4rpb3m93czggz4qaz-coreutils-8.31/bin/install -c .libs/libatomic.a /nix/store/bcxnz25rnp96sp4kv1lkfrq4qgnkb0fr-x86_64-unknown-linux-gnu-stage-final-gcc-debug-9.2.0/x86_64-unknown-linux-gnu/lib/../lib64/libatomic.a
libtool: install: chmod 644 /nix/store/bcxnz25rnp96sp4kv1lkfrq4qgnkb0fr-x86_64-unknown-linux-gnu-stage-final-gcc-debug-9.2.0/x86_64-unknown-linux-gnu/lib/../lib64/libatomic.a
libtool: install: x86_64-unknown-linux-gnu-ranlib /nix/store/bcxnz25rnp96sp4kv1lkfrq4qgnkb0fr-x86_64-unknown-linux-gnu-stage-final-gcc-debug-9.2.0/x86_64-unknown-linux-gnu/lib/../lib64/libatomic.a
libtool: finish: PATH="/nix/store/jkgmmvdvbihk1q8ba60g1adknw5fl24a-clang-wrapper-7.1.0/bin:/nix/store/clnxcvg5p8mmywz5ka09g3lqdxqpfxdi-clang-7.1.0/bin:/nix/store/isghh28v3kjza1h4rpb3m93czggz4qaz-coreutils-8.31/bin:/nix/store/0cq60lg3vxisz6y3p7swg3zz8vqyg1h9-cctools-binutils-darwin-wrapper-927.0.2/bin:/nix/store/48maa4vgnzbpwpxqrry1q3pyr3jhcxr8-cctools-binutils-darwin-927.0.2/bin:/nix/store/isghh28v3kjza1h4rpb3m93czggz4qaz-coreutils-8.31/bin:/nix/store/fndi62s2wjhnj3h91wfxql2ychhyss8l-texinfo-6.5/bin:/nix/store/4f7clfcgsjksa96ykwnjz98rhjhpkk9k-which-2.21/bin:/nix/store/09ip0qgabi4rbfrbz37iy6n5y1v3kxrv-gettext-0.20.1/bin:/nix/store/aa6ch6qv9xh3rj0bl2916af1560rk0iq-perl-5.30.1/bin:/nix/store/jkgmmvdvbihk1q8ba60g1adknw5fl24a-clang-wrapper-7.1.0/bin:/nix/store/clnxcvg5p8mmywz5ka09g3lqdxqpfxdi-clang-7.1.0/bin:/nix/store/isghh28v3kjza1h4rpb3m93czggz4qaz-coreutils-8.31/bin:/nix/store/0cq60lg3vxisz6y3p7swg3zz8vqyg1h9-cctools-binutils-darwin-wrapper-927.0.2/bin:/nix/store/48maa4vgnzbpwpxqrry1q3pyr3jhcxr8-cctools-binutils-darwin-927.0.2/bin:/nix/store/isghh28v3kjza1h4rpb3m93czggz4qaz-coreutils-8.31/bin:/nix/store/0cq60lg3vxisz6y3p7swg3zz8vqyg1h9-cctools-binutils-darwin-wrapper-927.0.2/bin:/nix/store/48maa4vgnzbpwpxqrry1q3pyr3jhcxr8-cctools-binutils-darwin-927.0.2/bin:/nix/store/isghh28v3kjza1h4rpb3m93czggz4qaz-coreutils-8.31/bin:/nix/store/pd8j76bi0zss1c7vm4vplzisjlzikv24-x86_64-unknown-linux-gnu-binutils-wrapper-2.31.1/bin:/nix/store/4zphsj777x830s2bvl9m5m0b4zdas4w6-x86_64-unknown-linux-gnu-binutils-2.31.1/bin:/nix/store/lid1bjgwhsjmm015ix6y288zi7qnrb81-glibc-2.30-x86_64-unknown-linux-gnu-bin/bin:/nix/store/isghh28v3kjza1h4rpb3m93czggz4qaz-coreutils-8.31/bin:/nix/store/gk0hg7l81xdgsci8xbzlqa5g28yk3qn6-gnused-4.8/bin:/nix/store/isghh28v3kjza1h4rpb3m93czggz4qaz-coreutils-8.31/bin:/nix/store/94p276kykapni749fiv5j4zlsswrrmpb-findutils-4.7.0/bin:/nix/store/1ay10qvjclkdsqdfy61yls9r7n28is8r-diffutils-3.7/bin:/nix/store/gk0hg7l81xdgsci8xbzlqa5g28yk3qn6-gnused-4.8/bin:/nix/store/nvflwcqz95plxzip2xd18wc88szsyy8q-gnugrep-3.4/bin:/nix/store/pb3jclznx8s7mr2zp96ijw145igp3fn3-gawk-5.0.1/bin:/nix/store/mdmwvkdm8zj38hvsiq1kya4ljc3pskzn-gnutar-1.32/bin:/nix/store/ps0xvlf4zzylzswdjj0b17wfqfyp35l9-gzip-1.10/bin:/nix/store/qzcsngljrpy4481cfkihafgcqdl8av1n-bzip2-1.0.6.0.1-bin/bin:/nix/store/g0avwbgh2yz3ps1nmnrxxp4c6hzalvyw-gnumake-4.2.1/bin:/nix/store/1p4z3a5k6fpvswb6hiiqzj43mavl8pi7-bash-4.4-p23/bin:/nix/store/iq4c221rrjz04sgj2bcl7qiaqx90x4dq-patch-2.7.6/bin:/nix/store/1jmkd5ms8k2m4zwah5csnx8hsb5q541v-xz-5.2.4-bin/bin:/sbin" ldconfig -n /nix/store/bcxnz25rnp96sp4kv1lkfrq4qgnkb0fr-x86_64-unknown-linux-gnu-stage-final-gcc-debug-9.2.0/x86_64-unknown-linux-gnu/lib/../lib64
/private/tmp/nix-build-x86_64-unknown-linux-gnu-stage-final-gcc-debug-9.2.0.drv-2/build/x86_64-unknown-linux-gnu/libatomic/libtool: line 1118: /nix/store/lid1bjgwhsjmm015ix6y288zi7qnrb81-glibc-2.30-x86_64-unknown-linux-gnu-bin/bin/ldconfig: cannot execute binary file: Exec format error
```

**Additional context**

It looks like `/nix/store/4crnpfmsqk9py2wajhm2hyfz9r0116y7-glibc-2.30-x86_64-unknown-linux-gnu-bin/bin` is ending up on the GCC builder's $PATH for some reason. It's not immediately obvious to me what causes that.

**Notify maintainers**
@Synthetica9 

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.4.0, macOS 10.15.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"darwin, home-manager, nixpkgs-20.09pre221814.10100a97c89"`
 - channels(gaelan): `"darwin, home-manager, nixpkgs-20.09pre221814.10100a97c89"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Channels are irrelevant, this bug is reported against git checkout of Nixpkgs 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - gcc-unwrapped
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87724
