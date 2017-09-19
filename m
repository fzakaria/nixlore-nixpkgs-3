From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nfs: allow setting the path to krb5.keytab
Date: Tue, 19 Sep 2017 23:26:42 +0000
Message-ID: <29581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29581
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently the `rpc-gssd.service` has a `ConditionPathExists` clause that can
never be met, because it's looking for stateful data inside `/nix/store`.

`auth-rpcgss-module.service` also only starts if this file exists.

Fixes NixOS/nixpkgs#29509.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

- Added an argument `keytabPath` to the `nfs-utils` expression, which defaults to `/etc/krb5.keytab` (the path that nfs-utils uses by default)
- Added a `keytabPath` configuration option at `services.nfs.keytabPath` which is passed to the `nfs-utils` expression.

At first I tried setting `systemd.services.rpc-gssd.unitConfig.ConditionPathExists = /etc/krb5.keytab;`, but it didn't work.

I'm not sure this is the best way to do it but it seems to work for me.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29581
base-commit: 55c58c0826cd8ac01fecf3233175c642cc948067
