From: "phdoerfler" <phdoerfler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Wrapped ${mailbox.name} in "s to allow for space in mailbox names.
Date: Mon, 05 Feb 2018 16:11:24 +0000
Message-ID: <34629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34629
X-GitHub-Login: phdoerfler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Without this fix the following nix expression:
```
{
  name = "Trashy McTrashface";
  auto = "subscribe";
  specialUse = "Trash";
}
```
becomes
```
mailbox Trashy McTrashface {
  auto = subscribe
  special_use = \Trash
}
```
but it should be
```
mailbox "Trashy McTrashface" {
  auto = subscribe
  special_use = \Trash
}
```
or else dovecot2 won't start

`Feb 05 16:00:28 nixos dovecot2-pre-start[20738]: doveconf: Fatal: Error in configuration file /etc/dovecot/dovecot.conf line 36: Expecting '{'`

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34629
base-commit: 65f90f9c67027586d554e9098cfc540386791bcd
