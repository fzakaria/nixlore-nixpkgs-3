From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs-24.5 macport build fails on OS X
Date: Sun, 07 Feb 2016 10:23:30 +0000
Message-ID: <12863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12863
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the failure:

``` shell
Finding pointers to doc strings...
Finding pointers to doc strings...done
Dumping under the name emacs
unexec: not enough room for load commands for new __DATA segments (increase headerpad_extra in configure.in to at least 11B8)
--- List of All Regions ---
   address     size prot maxp
--- List of Regions to be Dumped ---
   address     size prot maxp
--- Header Information ---
Magic = 0xfeedfacf
CPUType = 16777223
CPUSubType = -2147483645
...
Writing unknown           command
Writing LC_FUNCTION_STARTS command
Writing LC_DATA_IN_CODE   command
Makefile:826: recipe for target 'bootstrap-emacs' failed
make[1]: *** [bootstrap-emacs] Error 1
make[1]: Leaving directory '/private/var/folders/h_/2t30cxtx7pg0b_nrzk0zdx9w0000gn/T/nix-build-emacs-24.5-mac-5.15.drv-0/emacs-24.5/src'
Makefile:393: recipe for target 'src' failed
make: *** [src] Error 2
builder for ‘/nix/store/7kn1xip1qq97s94r24lm7a1qn0gjpjv1-emacs-24.5-mac-5.15.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/k7lrxvip7nvrnqa9zxpzcnjdxwiwicfn-emacs-env.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/d40v8qjs87chpsbq61pjlc8hwnb3rsdl-exceptions-0.8.2.1.tar.gz’
cannot build derivation ‘/nix/store/8rjws9lnsnvsi5ajg3317jhll51dr4qi-hindent-4.6.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/vzmbd4xli7n09g8p4r3g8idgdp76g6qd-structured-haskell-mode-1.0.20.drv’: 1 dependencies couldn't be built
killing process 84549
cannot build derivation ‘/nix/store/dng0sh0514gbnwg9703y4lkngyjfzn7y-meta-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/dng0sh0514gbnwg9703y4lkngyjfzn7y-meta-env.drv’ failed
```

This is a common problem with Emacs on the Mac and can be fixed by adding `"-headerpad_max_install_names"` to NIX_CLFAGS_LINK. I'll submit a PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12863
