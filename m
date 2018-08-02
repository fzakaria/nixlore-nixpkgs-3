From: "jhenahan" <jhenahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap tools broken on macOS 10.14 Mojave - fork() issue
Date: Thu, 02 Aug 2018 02:27:05 +0000
Message-ID: <44160.c409785177@nixpkgs.nixlore.dev>
In-Reply-To: <44160@nixpkgs.nixlore.dev>
References: <44160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44160#issuecomment-409785177
X-GitHub-Login: jhenahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding more verbosity hasn't given me much more info, but I can gist a full log if it'll help. I assume it's in bootstrapTools because that's the first drv failing. `nix-env -i hello -vvv` gets me
```
<snip>
building of '/nix/store/jgmzc9lnxxhzncvrwfmg6gn445skfn90-help2man-1.47.6.drv': have derivation
acquiring write lock on '/nix/var/nix/temproots/42839'
downgrading to read lock on '/nix/var/nix/temproots/42839'
building of '/nix/store/jgmzc9lnxxhzncvrwfmg6gn445skfn90-help2man-1.47.6.drv': all outputs substituted (maybe)
downloading 'http://tarballs.nixos.org/sha256/4e321a7bf05f382437dee9f10d727affe25244466690ab0e180f653a0d2f17a2'...
starting download of http://tarballs.nixos.org/sha256/4e321a7bf05f382437dee9f10d727affe25244466690ab0e180f653a0d2f17a2
objc[43692]: +[__NSPlaceholderArray initialize] may have been in progress in another thread when fork() was called.
objc[43692]: +[__NSPlaceholderArray initialize] may have been in progress in another thread when fork() was called. We cannot safely call it or ignore it in the fork() child process. Crashing instead. Set a breakpoint on objc_initializeAfterForkError to debug.
downloading 'http://tarballs.nixos.org/stdenv-darwin/x86_64/d5bdfcbfe6346761a332918a267e82799ec954d2/bzip2'...
starting download of http://tarballs.nixos.org/stdenv-darwin/x86_64/d5bdfcbfe6346761a332918a267e82799ec954d2/bzip2
objc[43694]: +[__NSPlaceholderArray initialize] may have been in progress in another thread when fork() was called.
objc[43694]: +[__NSPlaceholderArray initialize] may have been in progress in another thread when fork() was called. We cannot safely call it or ignore it in the fork() child process. Crashing instead. Set a breakpoint on objc_initializeAfterForkError to debug.
downloading 'http://tarballs.nixos.org/stdenv-darwin/x86_64/d5bdfcbfe6346761a332918a267e82799ec954d2/cpio'...
starting download of http://tarballs.nixos.org/stdenv-darwin/x86_64/d5bdfcbfe6346761a332918a267e82799ec954d2/cpio
objc[43696]: +[__NSPlaceholderArray initialize] may have been in progress in another thread when fork() was called.
objc[43696]: +[__NSPlaceholderArray initialize] may have been in progress in another thread when fork() was called. We cannot safely call it or ignore it in the fork() child process. Crashing instead. Set a breakpoint on objc_initializeAfterForkError to debug.
downloading 'http://tarballs.nixos.org/stdenv-darwin/x86_64/d5bdfcbfe6346761a332918a267e82799ec954d2/mkdir'...
starting download of http://tarballs.nixos.org/stdenv-darwin/x86_64/d5bdfcbfe6346761a332918a267e82799ec954d2/mkdir
objc[43698]: +[__NSPlaceholderArray initialize] may have been in progress in another thread when fork() was called.
objc[43698]: +[__NSPlaceholderArray initialize] may have been in progress in another thread when fork() was called. We cannot safely call it or ignore it in the fork() child process. Crashing instead. Set a breakpoint on objc_initializeAfterForkError to debug.
downloading 'http://tarballs.nixos.org/stdenv-darwin/x86_64/d5bdfcbfe6346761a332918a267e82799ec954d2/sh'...
starting download of http://tarballs.nixos.org/stdenv-darwin/x86_64/d5bdfcbfe6346761a332918a267e82799ec954d2/sh
objc[43700]: +[__NSPlaceholderArray initialize] may have been in progress in another thread when fork() was called.
objc[43700]: +[__NSPlaceholderArray initialize] may have been in progress in another thread when fork() was called. We cannot safely call it or ignore it in the fork() child process. Crashing instead. Set a breakpoint on objc_initializeAfterForkError to debug.
building of '/nix/store/qbr6qqs9gi96r5dpamalb76725zyyvj3-bootstrap-tools.cpio.bz2.drv': got EOF
building of '/nix/store/qbr6qqs9gi96r5dpamalb76725zyyvj3-bootstrap-tools.cpio.bz2.drv': woken up
building of '/nix/store/mswwp45p6pzbb3zv604h3li6lsm43l6s-bzip2.drv': got EOF
building of '/nix/store/mswwp45p6pzbb3zv604h3li6lsm43l6s-bzip2.drv': woken up
building of '/nix/store/fn6dmhxmki9ppkfgibr054z65sqxnw34-cpio.drv': got EOF
building of '/nix/store/fn6dmhxmki9ppkfgibr054z65sqxnw34-cpio.drv': woken up
building of '/nix/store/5pgkcx95qbbjsdk04hxngqc1fnaxgjgf-mkdir.drv': got EOF
building of '/nix/store/5pgkcx95qbbjsdk04hxngqc1fnaxgjgf-mkdir.drv': woken up
building of '/nix/store/ycjc52zyp25h42br5ikz0sip84vfynh8-sh.drv': got EOF
building of '/nix/store/ycjc52zyp25h42br5ikz0sip84vfynh8-sh.drv': woken up
building of '/nix/store/qbr6qqs9gi96r5dpamalb76725zyyvj3-bootstrap-tools.cpio.bz2.drv': build done
killing process 43692
builder process for '/nix/store/qbr6qqs9gi96r5dpamalb76725zyyvj3-bootstrap-tools.cpio.bz2.drv' finished
killing all processes running under uid '30001'
builder for '/nix/store/qbr6qqs9gi96r5dpamalb76725zyyvj3-bootstrap-tools.cpio.bz2.drv' failed due to signal 6 (Abort trap: 6)
<snip>
```
I suspect this is Cocoa churn, as usual, but I don't have many good ideas about where to look.

I've also been using `--option substitute false` because I keep getting `unexpected end-of-file` like so:
```
checking substituter 'https://cache.nixos.org' for path '/nix/store/fyq4whg2lzgx2qw43ip6zni7g1lvfrv6-hello-2.10'
querying info about '/nix/store/fyq4whg2lzgx2qw43ip6zni7g1lvfrv6-hello-2.10' on 'https://cache.nixos.org'...
downloading 'https://cache.nixos.org/fyq4whg2lzgx2qw43ip6zni7g1lvfrv6.narinfo'...
starting download of https://cache.nixos.org/fyq4whg2lzgx2qw43ip6zni7g1lvfrv6.narinfo
error: unexpected end-of-file
```
I don't know if that indicates that something else may be broken or if it's an entirely separate thing.
