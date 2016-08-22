From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] evolution: improve out-of-gnome use
Date: Mon, 22 Aug 2016 22:11:31 +0000
Message-ID: <17926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17926
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Evolution didn't work.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Add `evolution_data_server` to `propagatedUserEnvPkgs`. Evolution needs
`${gnome3.evolution_data_server}/libexec/evolution-source-registry` to
be running to be able to find or create any account settings at all, and
it apparently doesn't know to start it if it's not in the user env.

Add `libgnome_keyring` and `dconf` to `buildInputs`, add
`glib_networking` and `dconf` to `GIO_EXTRA_MODULES` in the wrapper
script. `libgnome_keyring` appears to be necessary for evolution to
remember a password even for a single session, even if it doesn't get
added to the keyring permanently. `dconf` is necessary to persist
preferences. `glib_networking` is necessary to connect to mail servers.

Also fix wrapping `libexec` binaries, even though I'm not sure that
improves anything.

---

Closes #12756.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17926
base-commit: 3f70fcd4c1512345a5a8a5e41da8a83839a1b16e
