From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problems with introduction of node2nix
Date: Tue, 06 Sep 2016 20:38:24 +0000
Message-ID: <18374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18374
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The introduction of node2nix via 5ce6cd0106242648ccc9e7ea64716a866eca152c seems to break something:

```
$ nix-env -i hello --show-trace # does not really matter what package I install
error: while evaluating ‘callPackageWith’ at /Users/tpflug/nixpkgs/lib/customisation.nix:93:35, called from /Users/tpflug/nixpkgs/pkgs/top-level/all-packages.nix:10271:14:
while evaluating ‘makeOverridable’ at /Users/tpflug/nixpkgs/lib/customisation.nix:54:24, called from /Users/tpflug/nixpkgs/lib/customisation.nix:97:8:
while evaluating anonymous function at /Users/tpflug/nixpkgs/pkgs/servers/dnschain/default.nix:1:1, called from /Users/tpflug/nixpkgs/lib/customisation.nix:56:12:
while evaluating ‘override’ at /Users/tpflug/nixpkgs/lib/customisation.nix:60:22, called from /Users/tpflug/nixpkgs/pkgs/servers/dnschain/default.nix:8:8:
while evaluating ‘makeOverridable’ at /Users/tpflug/nixpkgs/lib/customisation.nix:54:24, called from /Users/tpflug/nixpkgs/lib/customisation.nix:60:31:
anonymous function at /Users/tpflug/nixpkgs/pkgs/development/node-packages/default-v4.nix:1:1 called with unexpected argument ‘self’, at /Users/tpflug/nixpkgs/lib/customisation.nix:56:12
```
### Steps to reproduce

This happens for me on OSX on any commit after 5ce6cd0106242648ccc9e7ea64716a866eca152c regardless of what package I try to install
## Technical details
- System: OSX
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre-git

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18374
