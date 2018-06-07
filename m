From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/qemu: tell qemu where to find smbd
Date: Thu, 07 Jun 2018 05:11:20 +0000
Message-ID: <41615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41615
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

QEMU is able to start a Samba server to facilitate sharing files between the guest and host, but it needs to be told where the `smbd` binary is at compile time.

Before this change, QEMU threw an error if run with `-net user,smb=/path/to/shared/folder` even if `smbd` was in `$PATH`:
```
qemu-system-x86_64: Could not find 'smbd', please install it
```
Despite the comment on this line, it doesn't appear to have worked:

https://github.com/NixOS/nixpkgs/blob/f5b0d6d88963b77659348805f5347bb6655ec713/pkgs/applications/virtualization/qemu/default.nix#L103

This change fixes that if built with `smbdSupport = true`.

###### Things done

Note that I didn't test all the binaries because there's a lot of them, but I did test `qemu-system-x86_64`.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41615
base-commit: f5b0d6d88963b77659348805f5347bb6655ec713
