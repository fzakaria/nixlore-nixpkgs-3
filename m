From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome-terminal: refactor wrapping variables in binaries
Date: Tue, 22 Mar 2016 11:50:29 +0000
Message-ID: <14117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14117
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Currently running `gnome-terminal` with a specific profile outside of the GNOME desktop fails because not all relevant environment variables are not wrapped in binaries.

```
$ gnome-terminal --window-with-profile=mutt
(gnome-terminal:6019): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Trace/breakpoint trap
```

This PR fixes that by automating variable wrapping with `wrapGAppsHook` instead of explicitly using `wrapProgram`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14117
base-commit: 9bb2dd5e10adcf78cd6a0aa13ae04e1a9e429903
