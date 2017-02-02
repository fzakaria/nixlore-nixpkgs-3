From: "jekor" <jekor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] open-vm-tools: build vmhgfs-fuse
Date: Thu, 02 Feb 2017 07:27:08 +0000
Message-ID: <22364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22364
X-GitHub-Login: jekor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

open-vm-tools has switched from a kernel module to fuse for vmhgfs (shared folders) in version 10. Adding fuse as a build dependency so that vmhgfs-fuse gets built.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22364
base-commit: 311ec6abd5baf9b71a5d764b30cf5f078a44db61
