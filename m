From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] postgresql: fix nixos tests and add xml support
Date: Sat, 15 Jul 2017 15:00:25 +0000
Message-ID: <27405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27405
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Was looking at the [XML functions](https://www.postgresql.org/docs/9.6/static/functions-xml.html), and thought it might be generally useful to enable them by default, as is done in Ubuntu and Arch.

Also noticed that the tests could not be invoked with `nix-build nixos/tests/postgresql.nix`, so fixed that.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] Linux
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`) -- only `postgres` and `psql`
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/cc @zagy @ocharles

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27405
base-commit: 81736497a4dcf9f79591a12685f616e56f4a086c
