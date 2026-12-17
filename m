From: "kfowler" <kfowler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapQtAppsHook: "read error: Is a directory" for symlinks to directories
Date: Thu, 17 Dec 2026 04:43:20 +0000
Message-ID: <603508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603508
X-GitHub-Login: kfowler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`wrapQtAppsHook` prints `read error: Is a directory` for every symbolic link to a directory under the directories it scans (`bin`, `libexec`, ...). The build still succeeds and nothing is wrapped incorrectly, but the messages look like a failure.

The hook selects candidates with

```sh
find "$targetDir" ! -type d -executable -print0
```

(`pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh`; the Qt 5 hook has the same line.) `-type d` tests the link itself, so a symlink to a directory is not excluded, and `-executable` follows the link and succeeds because directories are searchable. Each such link is then passed to `isELF` and `isMachO`, whose `read` from a directory fails:

```
/nix/store/...-stdenv-linux-no-cc/setup: line 524: read: 10: read error: Is a directory
/nix/store/...-stdenv-linux-no-cc/setup: line 535: read: 10: read error: Is a directory
```

Both calls return non-zero, so the link is skipped, which is the intended result; only the two error lines per link are wrong.

### Steps to reproduce

Build any derivation that has the hook in `nativeBuildInputs` and whose output contains a symlink to a directory under `libexec` (or `bin`). A `buildEnv`-style environment that merges packages with subdirectories of `libexec` shows it: six directory links gave twelve error lines per build.

Minimal check of the selector:

```sh
mkdir -p t/libexec/real && ln -s real t/libexec/link
find t/libexec ! -type d -executable        # prints t/libexec/link
find t/libexec -xtype f -executable         # prints nothing
```

### Expected behavior

Symlinks to directories are not considered, and no error is printed.

### Possible fix

Select regular files and symlinks to regular files:

```sh
find "$targetDir" -xtype f -executable -print0
```

With that change in an overridden copy of the Qt 6 hook, the errors disappear and the same set of executables is wrapped (checked on x86_64-linux). An alternative is to make `isELF`/`isMachO` in stdenv return false for non-regular files.

### Additional context

Seen on x86_64-linux with a current nixpkgs; the line is unchanged on `master` at the time of writing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603508
