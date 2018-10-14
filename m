From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ddclient: WARNING: file /run/ddclient/ddclient.conf: file /run/ddclient/ddclient.conf must be accessible only by its owner.
Date: Sun, 14 Oct 2018 19:25:37 +0000
Message-ID: <48433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48433
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The NixOS module for ddclient installs the config file world-readable, since commit 642c8a8d8dae5047d5020578d36558a3dea465ce. This results in the following warning from ddclient:

```
WARNING:  file /run/ddclient/ddclient.conf: file /run/ddclient/ddclient.conf must be accessible only by its owner.
```

### Steps to reproduce
* Enable the NixOS ddclient module: ```services.ddclient = { enable = true; configFile = "/path/to/ddclient.conf"; }```
* When ddclient runs, /path/to/ddclient.conf will appear world-readable as /run/ddclient/ddclient.conf.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.821.4dd9cd3f69e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(bfo): `""`
 - channels(root): `"nixos-18.09.821.4dd9cd3f69e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48433
