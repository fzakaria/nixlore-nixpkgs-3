From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/transmission: allow prestart to create directories
Date: Sun, 24 Jun 2018 20:53:48 +0000
Message-ID: <42537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42537
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change executes the systemd transmission service pre-start script as `root`
so that it's able to create any directories specified in the configuration. In addition,
a smoke-test is added to the existing tests.

###### Pre-start script

* Directories leading to a given directory are created (if missing) in mode 775 and owned by root (this is new).
* If the final directory does not exist:
  * Mode set to 770 (left unchanged)
  * ~~Group is changed to `transmission` (changed).~~
  * Owner and group are changed to `transmission` (changed).
  * ~~Ownership is left unchanged; Hence if the directory had to be created the file it will be owned by root.~~

Note that this does not guarantee that the directories are accessible by
transmission. For example, if the `download-dir` is set to `/home/alice/torrents`
the pre-start script will be able to create the directory, but because
`/home/alice` is owned by user `alice` and the mode is 700, transmission
won't be able to access it (since it runs under the user `transmission`).

###### Smoke-test

This change also updates the transmission NixOS test to attempt downloading a torrent.
The purpose is to ensure the transmission daemon can access its directories.

For example, by default adding a torrent via `transmission-remote` causes the daemon
to save the .torrent file to /var/lib/transmission/.config/torrents

The download is cancelled right after it's started.

Closes #41643

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - ~[ ] macOS~
   - ~[ ] other Linux distributions~
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

The command `nix path-info -S nixos/tests -f transmission.nix` produced: `error: path '/nix/store/5fzg0xpyhx82slw7i7d5761bkh9k3s8q-vm-test-run-transmission' is not valid` I don't know how to determine the closure size for this change.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42537
base-commit: 45ec8534b1ddb7ce1ac45e671fbc26fae04eea48
