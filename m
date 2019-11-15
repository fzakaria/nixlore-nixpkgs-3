From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: woeusb: "exit 0" failed with exit status "1"
Date: Fri, 15 Nov 2019 12:18:51 +0000
Message-ID: <73454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73454
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Flashing an USB with a windows ISO using `woeusb` yields the confusing error:
```
/nix/store/vpfd8yd71d29is4264xgpz636gwszsgr-woeusb-3.3.0/bin/.woeusb-wrapped: line 1676: echo: write error: Invalid argument
The command "exit 0" failed with exit status "1", program is prematurely aborted
```
Any case, the USB is correctly flashed.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p woeusb`
2. `woeusb --device /path/to/windows.iso /dev/sdx`

**Expected behavior**
`woeusb` should exit without failure.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.09.1223.cb2cdab7136 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1223.cb2cdab7136"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73454
