From: "hhomar" <hhomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cups: add perl to bindir
Date: Sun, 23 Jul 2017 18:09:04 +0000
Message-ID: <27592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27592
X-GitHub-Login: hhomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

My printer's ppd calls perl as part of the foomatic-rip command:

```
cupsd[10516]: /nix/store/lpk84rsbha199vm3k54498lqv2jswqj8-bash-4.4-p5/bin/bash: perl: command not found
cupsd[10516]: renderer exited with status 127
cupsd[10516]: PID 10946 (/nix/store/k69v6wfncnbr4kw0p6f06j3bh9lpl8d0-cups-progs/lib/cups/filter/foomatic-rip) stopped with status 9.
```

###### Things done

Please check what applies. Note that these are not hard requirements but mereley serve as information for reviewers.

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27592
base-commit: 407acb80fc0890e62597e170cc00d9e873e37e34
