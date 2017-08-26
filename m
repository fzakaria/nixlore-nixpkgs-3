From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install failing with nix-1.12 due to missing Perl
Date: Sat, 26 Aug 2017 18:46:02 +0000
Message-ID: <28595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28595
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With nix 1.12, `nixos-install` fails at [this line](https://github.com/NixOS/nixpkgs/blob/ee1f1216c6bd7394594b3ed69f5029ba2ebcf648/nixos/modules/installer/tools/nixos-install.sh#L106) due to Perl missing (as the TODO above states). The error this gives is (for searchability)

```
Can't open perl script "use Nix::Config; Nix::Config::readConfig; print $Nix::Config::config{"binary-caches"};": No such file or directory
```

### Steps to reproduce

- Set `nix.package = pkgs.nixUnstable;` and rebuild
- Call `nixos-install`

## Technical details

* System: 17.09.git.96457d2 (Hummingbird)
* Nix version: nix (Nix) 1.12pre5511_c94f3d55
* Nixpkgs version: 17.09.git.96457d26dd
* Sandboxing enabled: Yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28595
