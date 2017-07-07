From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go_1_6: Fix darwin (sierra) compile, backport systime syscall fix
Date: Fri, 07 Jul 2017 22:51:41 +0000
Message-ID: <27230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27230
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patches go1.6 minimally with a change that was backported
to upstream go1.4.

###### Motivation for this change

Trying to reproduce #18223, the build failed for me quite a bit worse, with stack traces such as in this golang issue: https://github.com/golang/go/issues/16627

It turns out that go1.6 is broken on macOS sierra. Not sure to what extent it makes sense to keep go1.6 working, but this adds a patch that fixes the build on my system.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27230
base-commit: 4cccbc256c3225c1cbfc58faff7149cc59b98be4
