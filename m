From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/gdm: use provided PAM login configuration wherever possible
Date: Fri, 13 Jan 2017 16:46:33 +0000
Message-ID: <21860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21860
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #20608, fixes #21859

###### Motivation for this change

GDM's PAM modules in NixOS are a mess. `pam.d/gdm` is never used (`gdm-password` is used for logging in) and instead of re-using what's provided by `pam.nix`, there are half-broken custom modules written bei `gdm.nix.`
These changes substack/include the existing `login` PAM module akin to Fedora and fix two other issues mentioned above. Without this patch, SSSD authentication will also not work because only `pam_unix.so` is loaded.

This probably needs more thorough testing, any help appreciated.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21860
base-commit: 41ac07b29f5971800e7d8b3367a4c06a485eb09e
