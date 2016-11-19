From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] containers module: Add readOnly and tmpfs options
Date: Sat, 19 Nov 2016 09:18:22 +0000
Message-ID: <20544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20544
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Enables the easy creation of stateless containers by turning the root file system read-only and file systems such as /var as a tmpfs.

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


The added options to containers allow nixos-containers be described
with:

 - readOnly: Mounts the root file system of the container as read-only.
 - tmpfs: allows one or more directories to be mounted as a read-only
          file system.

This makes it convenient to run volatile containers that do not retain
state.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20544
base-commit: b69f568f4c3ebaf48a7f66b0f051d28157a61afb
