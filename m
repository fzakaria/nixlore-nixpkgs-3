From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager-wait-online.service is broken
Date: Mon, 15 Apr 2019 12:38:09 +0000
Message-ID: <59603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59603
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

NetworkManager service has been renamed recently but it seems `NetworkManager-wait-online.service` hasn't been updated so it tries to uses `NetworkManager.service` instead of  `network-manager.service`.

### Steps to reproduce

1. Install network-manager
2. Run `sudo systemctl start NetworkManager-wait-online.service`
3. Watch it fail with:
```
Failed to start NetworkManager-wait-online.service: Unit NetworkManager.service not found.
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.7, NixOS, 19.03.git.ea497998e4b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-18.09.2505.46d3867a08a"`
 - nixpkgs: `<config-path>/vendor/nixpkgs-release`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59603
