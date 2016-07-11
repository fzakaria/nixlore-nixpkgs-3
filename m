From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lfe: init at 1.1.1
Date: Mon, 11 Jul 2016 18:38:17 +0000
Message-ID: <16865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16865
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add an LFE (Lisp Flavoured Erlang) package.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is a first pass at adding an LFE package.

N.B. man pages are ignored for now. Related: rvirding/lfe#250

I can't seem to get `make travis` (`rebar3 do eunit, ct`) to work either, since PropEr is considered unbuildable...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16865
base-commit: 2bb0d283afaca7267dbb5dd48b2032b0d9519200
