From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] slock service: init [wip]
Date: Fri, 14 Oct 2016 00:40:23 +0000
Message-ID: <19536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19536
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See commit message
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Currently segfaults! I don't know why and I can't find the suckless.org bug tracker. Any help is appreciated!

dmesg:

```
[32044.201974] slock[29777]: segfault at 0 ip 00007f8e33154bce sp 00007fffb4e49420 error 4 in libnss_files-2.24.so[7f8e3314f000+a000]
[32115.701816] slock[31514]: segfault at 0 ip 00007fc1d914fbce sp 00007ffce44fb900 error 4 in libnss_files-2.24.so[7fc1d914a000+a000]
[32122.491782] slock[31593]: segfault at 0 ip 00007f082f986bce sp 00007ffc1e1f3720 error 4 in libnss_files-2.24.so[7f082f981000+a000]
[32129.571144] slock[31702]: segfault at 0 ip 00007f86af449bce sp 00007fff4418d3f0 error 4 in libnss_files-2.24.so[7f86af444000+a000]
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19536
base-commit: 09e4b78b48fa9b5da00f44d2c01f0f9f16c3d406
