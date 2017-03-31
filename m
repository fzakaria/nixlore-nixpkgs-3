From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] sks-module: init
Date: Fri, 31 Mar 2017 23:28:12 +0000
Message-ID: <24516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24516
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I wrote this a long time ago but never actually finished it... :flushed: It should basically work but some stuff is still missing and it isn't really polished yet and I didn't spend that much time actually testing it. Also there are some difficult design decisions, especially regarding the initial building of the database (except for a "standalone" server (e.g. for a KSP) this can take a long time and one needs to download a huge keydump).

I hope I can actually finish it within the next few months. I thought it might be worth making a PR for the following reasons:
- I might get some early feedback (e.g. about good/bad design-decisions, currently unsupported use-cases, ...)
- It might already help someone in the meantime

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24516
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
