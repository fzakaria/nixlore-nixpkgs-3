From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error description for option conflicts
Date: Fri, 27 May 2016 10:56:09 +0000
Message-ID: <15747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15747
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I think, that error description for module options conflict is not newbie friendly. At least it should mention the ways to solve this conflict, e.g. `lib.mkForce` or `lib.mkOverride`. For example, you cannot set this option
### Steps to reproduce

module1:
```
{ networking.firewall.enable = true; }
```
module2:
```
{
   imports = [ ./module1.nix ];
   networking.firewall.enable = false;
}
```
results into
```
building Nix...
building the system configuration...
error: The option `networking.firewall.enable' has conflicting definitions, in `/etc/nixos/services/module.nix' and `<unknown-file>'.
(use ‘--show-trace’ to show detailed location information)
```
Example 2: one-liner
```
  containers.t.config.imports = [ <nixpkgs/nixos/modules/virtualisation/amazon-image.nix> ];
```
```
building Nix...
building the system configuration...
error: The unique option `containers.t.networking.hostName' is defined multiple times, in `/nix/store/28wbqc87ygsm1h1zzim2w843fa35iyz4-nixexprs.tar.xz/nixos/modules/virtualisation/amazon-image.nix' and `<unknown-file>'.
```
## Technical details
- System: 16.03.858.b8d7324 (Emu)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15747
