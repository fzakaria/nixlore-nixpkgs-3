From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Mon, 15 Aug 2016 09:43:02 +0000
Message-ID: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Consider two applications, "a" and "b". "a" uses Python 2.7 and enum34, which exports `enum` module. It calls "b" via exec, which uses Python 3.5. In this Python there's its own `enum` module, but it's overridden by enum34 because it's in `PYTHONPATH`. As a result `enum` module doesn't work and there are weird errors.

Real life example: `gajim` calls `qutebrowser` to open an URL, which crashes instead.

I don't know any better solution to this problem than the proposed patch. It looks good to me but it can potentially break some workflows which somehow rely on `PYTHONPATH` postfixes.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17749
base-commit: edb9416228a1c1087313ef52da375f8dd36c6ea4
