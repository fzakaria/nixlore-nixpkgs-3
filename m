From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dhcpcd prevents interface renaming from working
Date: Sun, 19 Aug 2018 18:32:33 +0000
Message-ID: <45346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45346
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
#44524 breaks the predictable interface naming in presence of eg. dhcpcd: https://hydra.nixos.org/build/79855242/nixlog/1

This blocks nixos-unstable.

### Steps to reproduce
`nix-build nixos/tests/predictable-interface-names.nix -A predictable`


## Technical details
Confirmed broken on 63d8458ee05592f2f3293703982031de9792c697

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45346
