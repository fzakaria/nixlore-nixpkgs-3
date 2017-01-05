From: "polyrod" <polyrod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bind-9.10.4-P4: bin/host collision
Date: Thu, 05 Jan 2017 13:42:25 +0000
Message-ID: <21677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21677
X-GitHub-Login: polyrod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When installing bind following packages collide binaries:
bind-9.10.4-P4-host/bin/host
bind-9.10.4-P4-dnsutils/bin/host

nix-env --setflag priority wont work because one cannot install one package standalone.
if you try to either , 
       nix-env -iA nixos.bind
       nix-env -iA nixos.dnsutils
       nix-env -iA nixos.host

, all three packeges are installed producing the collision.


### Steps to reproduce

nixenv -iA nixos.bind

## Technical details

* System: (NixOS: 17.03pre98008.59dbcef)
* Nix version: (nix-env (Nix) 1.11.4)
* Nixpkgs version: (17.03pre98008.59dbcef)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21677
