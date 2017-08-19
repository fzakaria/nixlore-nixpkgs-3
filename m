From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] fuse3: init at 3.1.1
Date: Sat, 19 Aug 2017 17:28:26 +0000
Message-ID: <28409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28409
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add `fuse3` (libfuse 3.x). Any help is welcome :smile: - I'm not that familiar with `libfuse`...

> ## Note to Packagers
>
> libfuse 3 is designed to be co-installable with libfuse 2. However, some files will be installed by both libfuse 2 and libfuse 3 (e.g. /etc/fuse.conf, the udev and init scripts, and the
mount.fuse(8) manpage). These files should be taken from libfuse 3. The format/content is guaranteed to remain backwards compatible with libfuse 2.
>
> We recommend to ship libfuse2 and libfuse3 in three separate packages: a libfuse-common package that contains files shared by libfuse 2+3 (taken from the libfuse3 tarball), and libfuse2 and
libfuse3 packages that contain the shared library and helper programs for the respective version.

### TODO:
- [x] Install libfuse 2 and 3 by default
- [x] /etc/fuse.conf from libfuse 3
  - We currently don't provide /etc/fuse.conf
- [x] udev and init scripts from libfuse 3
  - [x] udev rules from libfuse 3
  - [x] Init scripts not included
- [x] `mount.fuse` man page from libfuse 3 (~~TODO: define priority~~)
- [x] Add `libfuse-common` like recommended (added but not really used as own package)?
- [x] Merge the package definitions for 2.x and 3.x (e.g. common.nix, 2.nix and 3.nix)?
- [ ] Wait for some reviews (some things might be wrong/missing)

@mornfall would you like to maintain `libfuse3` as well?

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28409
base-commit: 137142a72cd6ef96b227dd0f1164504abf5546f1
