From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt5.6: darwin compatibility
Date: Thu, 08 Dec 2016 23:23:08 +0000
Message-ID: <21009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21009
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change


###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This extends the [prior attempt at adding darwin support](https://github.com/NixOS/nixpkgs/pull/20455) to support `qtbase-5.6.2` and updates hooks to reflect changes in how `qmake` supported on nixpkgs. @ttuegel @periklis and @matthewbauer all chimed in on the last version, I hope they can take another look to ensure things still look okay.

- qtbase builds on darwin
- Downstream qmake and cmake build configurations supported

Darwin-specific changes:

Prevent `qmake -project` from adding build support files in the temp
directory to the project.

Shrink the temp directory used for building with qmake.

The issue here is that `lndir` recreates the entire directory structure
of the module we are merging (e.g. the `out` and `dev` build outputs) into the temporary build environment. On
darwin, the framework directory structures mean that this shadow
directory tree is 17MB even though the file contents are all symlinks
into the store.

To address this, we symlink the `qmake` executable and the framework directories explicitly, and
use `lndir` for everything else. This brings the temp directory size down to 3.2MB.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21009
base-commit: 0ba9037bd89a1bfcd5ba02222709007d8a169316
