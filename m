From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd units associated with packages don't get picked up
Date: Sat, 23 Jun 2018 14:28:57 +0000
Message-ID: <42434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42434
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Evince, for example, has a systemd user service in `$out/lib/systemd/user`. This runs `evinced`, which is a daemon that it does something with. Currently, it can't find the service because the unit file gets installed to `/run/current-system/sw/lib/systemd/user`, which isn't somewhere systemd looks for units.

Ideally this would also work for packages installed with `nix-env`, so `~/.nix-profile/lib/systemd/user` should also be checked.

Here's the list of places systemd looks for user units according to the [man page](https://www.freedesktop.org/software/systemd/man/systemd.unit.html):

Path | Description
-- | --
$XDG_CONFIG_HOME/systemd/user.control or ~/.config/systemd/user.control | Persistent and transient configuration created using the dbus API ($XDG_CONFIG_HOME is used if set, ~/.config otherwise)
$XDG_RUNTIME_DIR/systemd/user.control
/run/systemd/transient | Dynamic configuration for transient units
/run/systemd/generator.early | Generated units with high priority (see early-dir in system.generator(7))
$XDG_CONFIG_HOME/systemd/user or $HOME/.config/systemd/user | User configuration ($XDG_CONFIG_HOME is used if set, ~/.config otherwise)
/etc/systemd/user | Local configuration
$XDG_RUNTIME_DIR/systemd/user | Runtime units (only used when $XDG_RUNTIME_DIR is set)
/run/systemd/user | Runtime units
$XDG_RUNTIME_DIR/systemd/generator | Generated units with medium priority (see normal-dir in system.generator(7))
$XDG_DATA_HOME/systemd/user or $HOME/.local/share/systemd/user | Units of packages that have been installed in the home directory ($XDG_DATA_HOME is used if set, ~/.local/share otherwise)
$dir/systemd/user for each $dir in $XDG_DATA_DIRS | Additional locations for installed user units, one for each entry in $XDG_DATA_DIRS
/usr/local/lib/systemd/user | Units of packages that have been installed system-wide
/usr/lib/systemd/user
$XDG_RUNTIME_DIR/systemd/generator.late | Generated units with low priority (see late-dir in system.generator(7))

Perhaps the simplest thing is to add those directories to `XDG_DATA_DIRS`? I don't know whether that would have any undesirable side-effects...

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42434
