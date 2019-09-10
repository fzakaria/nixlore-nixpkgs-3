From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapQtAppsHook fails to wrap PIEs
Date: Tue, 10 Sep 2019 06:33:59 +0000
Message-ID: <68404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68404
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Unfortunately, as I just discovered, some executables are built as PIEs (e.g. keepassxc) and these won't be wrapped after this change: https://github.com/nixos/nixpkgs/commit/88146a095f5040b5beb9612c63604493aefa9fd2. PIEs are technically isELFDyn, not isELFExec. Without wrapping, the programs won't start.

Ref. https://github.com/NixOS/nixpkgs/issues/65399.

**To Reproduce**
```
$ nix-build -A keepassxc && ./result/bin/keepassxc
[...]
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
[...]
Aborted (core dumped)
```

**Expected behavior**
PIEs would be wrapped too, and keepassxc would not abort startup.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.71, NixOS, 19.09.git.1a1a7ed (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.03.173426.541d9cce8af"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68404
