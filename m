From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syslinux broken on i686, blocking nixos-unstable
Date: Mon, 04 May 2020 21:24:49 +0000
Message-ID: <86846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86846
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
https://hydra.nixos.org/build/118203954/nixlog/2

**To Reproduce**
`nix-build nixos/release-combined.nix --arg supportedSystems '["i686-linux"]' -A nixpkgs.syslinux`

Bisect reveals a09878c2056867fea2fa74914d6af8570cdfd870 #85094 as the cause

cc @ajs124 @peterhoeg :wave:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86846
