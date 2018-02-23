From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oath-toolkit: Switch over to git branch (GCC7 fix)
Date: Fri, 23 Feb 2018 09:31:02 +0000
Message-ID: <35389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35389
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The git repo doesn't contain a configure script which adds a lot of
build dependencies.

###### Motivation for this change
https://github.com/NixOS/nixpkgs/issues/35326

Approaches rejected:
* Rejected pulling just the GL fix patch from upstream (https://gitlab.com/oath-toolkit/oath-toolkit/commit/a7a989a9e33474aca941fe037259b0289177748e) because this triggers an autoconf rerun, which requires aclocal-1.14, and we don't have automake-1.14 packaged to support this.
* Rejected rerunning autoconf/autoreconf/automake for the above. That would fail on GL_INIT m4 macros not being there.
* Rejected not pulling any patches but running "make -f cfg.mk glimport", which runs gnulib-tool import, which presumably updates gnulib's source. This fails with "/nix/store/[..]-gnulib-0.1-357-gffe6467/gnulib-tool: line 4718: ./build-aux/git-version-gen.tmp: Permission denied"

As much as I dislike pulling this from a git repo directly, I haven't found any other way to fix this reasonably easy.

###### Things done
Test my local TOTP logins. They work as expected.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35389
base-commit: c2fbd472a4ebaae739257a3df93aef25f19dd04f
