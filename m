From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: simp_le is broken on nixos-unstable-small
Date: Fri, 23 Mar 2018 08:24:49 +0000
Message-ID: <37689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37689
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`simp_le: error: unrecognized arguments: --tos_sha256 <hash>`

### Steps to reproduce
```nix
  services.nginx = {
    enable = true;
    virtualHosts.${host}.enableACME = true;
  };
```
Works at `cc4677c36ee8d880e881459ad114fd2224b3ac1c` (nixos-unstable)
Broken at `f83cbf20292cfde64e2df49bf0bd84338749c49e` (nixos-unstable-small)

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37689
