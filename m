From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] containers module: Add tmpfs options
Date: Sat, 19 Nov 2016 16:29:30 +0000
Message-ID: <20557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20557
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Enables the easy creation of stateless containers by turning data filesystems such as /var into a tmpfs.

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


Allows one or more directories to be mounted as a read-only file system.

This makes it convenient to run volatile containers that do not retain
application state.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20557
base-commit: c531cc2303ba6190e311a330cedea6465cfab4d7
