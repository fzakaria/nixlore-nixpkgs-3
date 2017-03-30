From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] gpgme: 1.8.0 -> 1.9.0
Date: Thu, 30 Mar 2017 22:41:28 +0000
Message-ID: <24491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24491
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

**Note**: This drops support for `gnupg1orig` via `useGnupg1`, due to the following reasons:
- No other package in this repo depends on this
- `gpgProgram` wasn't actually used
- `gnupg` was used instead of `gpgStorePath` as build input
- The name `gnupg1` was misleading because it was actually `gnupg1orig`
- Using `gnupg1orig` should still be possible by simply overwriting `gnupg`.

@fuuzetsu I added myself as a maintainer since I assume you don't have much time for this atm (correct me if I'm wrong :smile:).

`nix-shell -p nox --run "nox-review wip"` is currently failing for `kde4.pykde4` but that package was actually failing before. Can we actually remove that package btw? I'm not that familiar with KDE and the KDE 4 removal (just noticed the announcement on nix-dev).

#### Noteworthy changes in version 1.9.0

From the mailinglist:

 * Clarified meaning of the 'expire' parameter of gpgme_op_createkey
   and gpgme_op_createsubkey.  New flag to force a key without an
   expiration date.

 * New function gpgme_op_keylist_from_data_start to list keys from
   data objects without importing them.

 * New function gpgme_op_set_uid_flag to flag a key as primary.

 * New function gpgme_op_decrypt_ext to run decryption with special
   flags.  This can for example be used to unwrap keys (remove only
   the encryption layer).

 * New encryption flags to wrap a key (adding an encryption layer to
   an OpenPGP message) or to create anonymously encrypted messages.

 * Support for adduid and revuid operations in the C++ bindings.

 * Support for smartcard key generation in the C++ bindings.

 * Several new functions for the Python binding.

 * Many smaller bug fixes.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` (except `calligra` (took very long...))
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24491
base-commit: 40d171855f7155df1a597184d7c61642eb48093e
