From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: seafile-client: fails to launch due to `Could not find the Qt platform plugin "xcb"` in 20.03
Date: Mon, 24 Feb 2020 19:10:09 +0000
Message-ID: <80976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80976
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `seafile-applet` binary fails to launch in `20.03beta`. 

Output:
```
$ seafile-applet
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

zsh: abort (core dumped)  seafile-applet
```

**To Reproduce**
Steps to reproduce the behavior:
1. Add `seafile-client` to `environment.systemPackages`
2. Start `seafile-applet` vis CLI

**Expected behavior**
The Seafile Applet starts without issues.

**Additional context**
This could be related to a missing `wrapQtAppsHook`, however [the expression](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/seafile-client/default.nix) looks like it does include an alternative way of the hook.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.5, NixOS, 20.03beta258.68df00b0ba6 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta258.68df00b0ba6, nixos-unstable-20.03pre206201.00915dcb631"`
 - channels(wucke13): `"nixos-unstable-20.03pre211190.a21c2fa3ea2, nixpkgs-unstable-19.09pre170896.6e5caa3f8ac, nixos-unstable-small-19.03pre161392.50bb0afa7ce"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80976
