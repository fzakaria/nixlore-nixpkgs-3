From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.interfaces.<name?>.ip4 address lost after suspend
Date: Thu, 13 Oct 2016 18:03:49 +0000
Message-ID: <19521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19521
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A static IPv4 address set with the `networking.interfaces.<name?>.ip4` interface is lost after the manchine has been suspended. When the machine wakes up again, the interface has no address.
### Steps to reproduce
``` nix
  networking.interfaces.enp2s0 = {
    ip4 = [ { address = "192.168.9.1"; prefixLength = 24; } ];
  };
```
```
$ nixos-rebuild test
(see that interface has IPv4 address
(enter suspended mode + wake up)
(see that interface has no address)
```
## Technical details
- System: NixOS 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19521
