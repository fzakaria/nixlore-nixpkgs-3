From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SoftEther: dataDir attribute overriding doesn't work
Date: Thu, 22 Feb 2018 15:12:14 +0000
Message-ID: <35339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35339
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

cc @rick68

`services.softether.dataDir` option is broken: `vpnserver[6214]: /nix/store/jl00fxkmwlhab1rsljnqci6pqm5r82ay-softether-4.20/bin/vpnserver: line 2: /var/lib/softether/vpnserver/vpnserver: No such file or directory`

### Steps to reproduce

Use module like
```nix
services.softether = {
  enable = true;
  dataDir = "/tmp/softether";
};
```
or test via nixpkgs alone

1. `nix-build --no-out-link -E 'with import <nixpkgs> {}; (pkgs.lib.overrideDerivation pkgs.softether (attrs: { dataDir = "/tmp/softether"; }))'`
2.  No /tmp/softether in $out `ls /nix/store/z80pn1vllp1lq5qjf1ddwn2w05mj9525-softether-4.20
bin/  var/`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35339
