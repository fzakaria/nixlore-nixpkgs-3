From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot coerce a set to a string at nixos/modules/system/boot/systemd-lib.nix:65:8
Date: Wed, 15 Mar 2017 13:59:21 +0000
Message-ID: <23921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23921
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Got error:
```
cannot coerce a set to a string at .../nixos/modules/system/boot/systemd-lib.nix:65:8
```
when trying to override `serviceConfig.Type` attribute:
```
systemd.services.tomcat.serviceConfig.Type = lib.mkForce "forking";
```
Inspecting source shows that some warning occured and warning generation crashed.
Inspecting the warning shows that ` "Systemd ${group} field ${name} cannot have value ${attr.${name}}.";`
But `"forking"` is a normal service type.

Looks like `mkForce` cannot be used here, which is very unintuitive.

## Technical details

* System: 17.03, was on 16.09 and 16.03 too

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23921
