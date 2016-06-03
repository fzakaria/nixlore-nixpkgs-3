From: "j-hao" <j-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs|emacs25pre: Check AT_FDCWD is not defined before define it
Date: Fri, 03 Jun 2016 02:27:19 +0000
Message-ID: <15940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15940
X-GitHub-Login: j-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This will fix https://github.com/NixOS/nixpkgs/issues/11723
The patch file is not needed for El Capitan. So when stop supporting 10.9, this file can be removed.
After build, run `src/emacs -batch -eval '(make-temp-name "abc")'` should produce no error message
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [X] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

https://github.com/NixOS/nixpkgs/issues/11723

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15940
base-commit: 7c19b395ebb8e41d814c64970c3b70ef6377a55b
