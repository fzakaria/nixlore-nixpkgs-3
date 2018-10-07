From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rmilter should not be enabled with Rspamd by default
Date: Sun, 07 Oct 2018 16:48:59 +0000
Message-ID: <48011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48011
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Rmilter is implicitly enabled ([here](https://github.com/NixOS/nixpkgs/blob/release-18.09/nixos/modules/services/mail/rmilter.nix#L55)) with Rspamd despite the former being deprecated.

This triggers a deprecation warning since `release-18.09` which was hard to trace:

> warning: `config.services.rmilter' is deprecated, `rmilter' deprecated and unsupported by upstream, and will be removed from next releases. Use built-in rspamd milter instead.

Rmilter should instead either be completely disabled by default, or conditionally disabled (with `versionAtLeast config.system.stateVersion "18.09"`).

CC package maintainers: @avnik @fpletz 

### Steps to reproduce

Set

```
  services.rspamd.enable = true;
```

And obtain said warning about Rmilter.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.70, NixOS, 18.03.133280.862fb5215f0 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09"`
 - channels(kea): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48011
