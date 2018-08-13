From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brightnessctl: udev process failed with exit code 1
Date: Mon, 13 Aug 2018 09:15:54 +0000
Message-ID: <44975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44975
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`hardware.brightnessctl.enable = true` installed the udev rules of `brightnessctl`, which failed to process during boot but succeed running manually using `sudo`.

By the way, why not add `brightnessctl` to `environment.systemPackages` while this option is enabled? I found it a little bit confusing...

### Steps to reproduce

set `hardware.brightnessctl.enable = true` , rebuild and reboot.


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.14, NixOS, 18.09pre148985.4af9ee49f1e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(mlatus): `"nixpkgs-18.09pre148985.4af9ee49f1e"`
 - nixpkgs: `/home/mlatus/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44975
