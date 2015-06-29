From: "aflatter" <aflatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs broken on darwin
Date: Mon, 29 Jun 2015 17:21:46 +0000
Message-ID: <8562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8562
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nodejs uses a patch (`pkgs/development/python-modules/gyp/no-darwin-cflags.patch`) that doesn't apply anymore, presumably since #8466 was merged. I commented out the `postPatch` hook and node compiles just fine, but I still have to verify that things are working as intended.

```
building path(s) ‘/nix/store/pv1l6a2dqwfy41ldnpvgp1i7arzfvkqr-nodejs-0.12.0’
unpacking sources
unpacking source archive /nix/store/846c6d0zaqpg50ph7h6vba3fgdprcmqj-node-v0.12.0.tar.gz
source root is node-v0.12.0
patching sources
applying patch /nix/store/w9f0cqmzjgpdcyfqaihzf80bdwn7x4xg-no-xcode.patch
patching file tools/gyp/pylib/gyp/xcode_emulation.py
patching file pylib/gyp/xcode_emulation.py
Hunk #1 succeeded at 346 (offset -137 lines).
Hunk #2 succeeded at 355 (offset -137 lines).
Hunk #3 FAILED at 513.
Hunk #4 succeeded at 402 (offset -145 lines).
Hunk #5 succeeded at 660 (offset -144 lines).
1 out of 5 hunks FAILED -- saving rejects to file pylib/gyp/xcode_emulation.py.rej
builder for ‘/nix/store/8ap1vgh9979cl8p4b3c4xl3r8nqs1iid-nodejs-0.12.0.drv’ failed with exit code 1
error: build of ‘/nix/store/8ap1vgh9979cl8p4b3c4xl3r8nqs1iid-nodejs-0.12.0.drv’ failed
```

cc @garbas @benmont

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8562
