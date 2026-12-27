From: "ranidspace" <ranidspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: immich: logs are spammed with `Unknown configuration environment variable: IMMICH_CONFIG_IGNORE_DB`
Date: Sun, 27 Dec 2026 04:36:28 +0000
Message-ID: <607910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607910
X-GitHub-Login: ranidspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When `services.immich.ignoreDBConfig = false;` which is the default, immich logs something similar to the following whenever viewing or change the settings or at random sometimes:

```
WARN [Api:SystemConfigService~48i25i.111] Unknown configuration environment variable: IMMICH_CONFIG_IGNORE_DB
```

This envvar is added by `pkgs/by-name/im/immich/0001-add-config-ignore-db-env.patch`, and while the warning is only a little bit annoying, it may be a sign that it could be improperly implemented, and could cause issues, however I cannot confirm any issues like that happening at all.

### Steps to reproduce

1. enable `services.immich.enable = true` with `ignoreDBConfig = false;`
2. navigate to `{IMMICH_URL}/admin/system-settings`
3. Change an option like the concurrency of a job
4. View the same error about `IMMICH_CONFIG_IGNORE_DB` appear a few times in logs (`journalctl -fxeu immich-server.service`)

### Minimal reproducer

```nix

```

### Expected behaviour

The envvar should be considered a proper variable by immich itself, and not be warning of issues.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0, NixOS, 27.05 (Axolotl), 27.05.20261224.cdaea04`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ranid/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ranid/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ranid/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ranid/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3wr3c6avpbcs8ckd4dag979r1nbj2cjq-lix-2.95.4/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/yjyzlba60d73wrg63794s7d9x4pxhm1k-source`

### Notify maintainers

@diogotcorreia @dotlambda @jvanbruegge @Scrumplex @titaniumtown

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607910
