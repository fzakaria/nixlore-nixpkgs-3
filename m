From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thinkpad module: Refusing to run without usable config file!
Date: Sun, 13 May 2018 18:49:33 +0000
Message-ID: <40452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40452
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Specifying 
```
services.thinkfan.enable = true;
```
results in 

```
Refusing to run without usable config file!
```

Even this fails:
```
services.thinkfan.enable = true;
services.thinkfan.sensor = "/proc/acpi/ibm/fan";
```

### Steps to reproduce
The file I do have is:

```
cat /proc/acpi/ibm/fan 
status:         enabled
speed:          3986
level:          auto
```

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.18, NixOS, 18.03.git.ef74caf (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - channels(coretemp): `"nixos-18.03.132192.ce0d9d638de"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40452
