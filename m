From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] upstart: wrap binaries and patch hard-coded paths
Date: Fri, 03 Feb 2017 17:14:40 +0000
Message-ID: <22410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22410
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I wanted to be able to use `init-checkconf` to validate upstart config files during a nix build. Unfortunately, the `init-checkconf` binary wasn't usable due to `PATH` issues, hard-coded binary paths, and not having executable permissions. A few patches got things working though. In addition, `init-checkconf` requires a dbus session to be available; I adapted a script which makes this possible into a nix expression.

Unfortunately, since I'm not actually *running* upstart, it's pretty much impossible for me to actually check that all binaries work. However, since the only changes are to auxiliary scripts, I think this is pretty safe.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22410
base-commit: 230c97c944af8507128a18d58eb97e633ee561fe
