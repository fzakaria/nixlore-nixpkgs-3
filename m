From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clear reproduction of Qt versions mismatch causing plasma failure
Date: Sun, 30 Sep 2018 06:14:27 +0000
Message-ID: <47552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47552
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all: ♥ nixos and the ability to create a self-contained configuration of a system which one can easily use to see a full system failure.

* * *

### What is this all about? 

Users may face issues when upgrading their system, if a Qt dependency was installed in their profile. Their user profile may be at a stale revision, which has a previous Qt version, and the system a newer, but at the same major version.

If the user uses `plasma` as their desktop, it could cause serious headaches, where their session decisively doesn't want to work anymore.

### But why?

This is because of how Qt loads its plugins. See #44047 where there is details about how Qt loads plugins.

### Reproducing

See [this gist](https://gist.github.com/samueldr/fae3aa2116c0380877d12287e7184412) which has a script (`./build.sh`) which can be used to build the VM represented in `configuration.nix`.

 1. Start the vm (`./build.sh`)
 1. Login as alice, password is `foobar`.
 1. Open `konsole` (type it in the app menu if you can't find it).
 1. Try starting `heimdall-frontend`. It should fail with: `qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.`
 1. Use the `break-env` script to install it "properly" (`nix-env -iA`)
 1. The script will tell you that `heimdall-frontend` should work, test it.
 1. Logout, (`loginctl terminate-user alice`)
 1. Try logging back in.

If the environment was broken as expected, it will restart sddm on login.

### What to do?

Ideally, fix this. See #44047 for an attempt at reviewing how nixpkgs-built Qt apps load their plugins.

Additionally, and for the current release, note in the release notes why plasma could be failing on upgrade, and how to resolve (update user environment OR uninstall Qt apps from there).

### What's left to check

Whether 17.09 -> 18.03 faced the same issue or if this is a regression. (Where a stale older minor version of Qt-latest would break plasma.)

### Related

 * An IRC user [faced the issue](https://logs.nix.samueldr.com/nixos/2018-09-29#1608324;).
 * if #44047 doesn't fix this, care should be taken so it does.
 * #47168 is a user facing a similar issue (but with less dire consequences.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47552
