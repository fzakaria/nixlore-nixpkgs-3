From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.influxdb service requires java ?
Date: Sun, 07 Apr 2019 16:58:01 +0000
Message-ID: <59124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59124
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Using `services.influxdb.enable = true` causes `jdk` to be installed, requiring options for java licence and unfree packages.

### Steps to reproduce

Configure influxdb in configuration.nix

```nix
services.influxdb.enable = true
```


## Technical details
```
# nixos-rebuild switch          
building Nix...
building the system configuration...
error: You must accept the Oracle Binary Code License Agreement for Java SE at
https://www.oracle.com/technetwork/java/javase/terms/license/index.html
by setting nixpkgs config option 'oraclejdk.accept_license = true;'

(use '--show-trace' to show detailed location information)
```
 - system: `"aarch64-linux"`
 - host os: `Linux 4.19.34, NixOS, 18.09.2478.f9576d0cce2 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2478.f9576d0cce2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59124
