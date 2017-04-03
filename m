From: "praduca" <praduca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xen-bridge sets incorrect netmask when using non default values for bridge adress/netmask
Date: Mon, 03 Apr 2017 09:12:03 +0000
Message-ID: <24588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24588
X-GitHub-Login: praduca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The xen bridge configuration set both the address and the netmask as `virtualisation.xen.bridge.address = 172.16.0.1`  and `virtualisation.xen.bridge.prefixLength = 16`. However, modifying the default behaviour only works for the address, the mask alters strangely.


### Steps to reproduce
Set `virtualisation.xen.bridge.address` to `10.3.0.1`  - works
Set `virtualisation.xen.bridge.prefixLength` to 23 gives 8 bit mask (255.0.0.0)


## Technical details

* System: 17.03.873.0c041520c3 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.873.0c041520c3"

Obs: this happens with the previous version of NixOS too (16.09).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24588
