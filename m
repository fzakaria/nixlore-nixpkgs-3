From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sysdig does not work
Date: Fri, 01 Apr 2016 06:21:25 +0000
Message-ID: <14359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14359
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: `Linux nixos 4.4.6 #1-NixOS SMP Wed Mar 16 15:43:17 UTC 2016 x86_64 GNU/Linux`
- System: `16.09pre79453.32b7b00 (Flounder)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `"16.09pre79453.32b7b00"`
## Describe your issue here

When installing `sysdig` and trying to run it, it does not find the sysdig driver.
### Expected result

sysdig starts and captures events.
### Actual result

sysdig fails with

```
Unable to load the driver
error opening device /dev/sysdig0. Make sure you have root credentials and that the sysdig-probe module is loaded.
```
### Steps to reproduce
- install sysdig (I did it via `environment.systemPackages` and `sudo nixos-rebuild switch`)
- try to run sysdig:

```
~ > sudo sysdig                                                                                                   
Unable to load the driver
error opening device /dev/sysdig0. Make sure you have root credentials and that the sysdig-probe module is loaded.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14359
