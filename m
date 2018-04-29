From: "nlvw" <nlvw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (nixos-install & nixos-enter) Chroot cannot resolve dns names
Date: Sun, 29 Apr 2018 03:38:42 +0000
Message-ID: <39665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39665
X-GitHub-Login: nlvw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After installing NixOS then using nixos-enter to chroot into the installation dns does not work.  I am trying to clone down a repository but it fails because it cannot resolve github.com.

Here is a picture of the of some commands run inside the chrooted installation
https://user-images.githubusercontent.com/5723368/39402951-9a9012b2-4b2b-11e8-80dd-65bc51e24b7c.PNG

[Bootstrap.sh](https://github.com/Wolfereign/nixos-configs/blob/8321bb6bbee9a1e38eabeaf81ccc920270f806c9/bootstrap.sh) being run to install and call the chrooted commands.
[Configuration.nix](https://github.com/Wolfereign/nixos-configs/blob/8321bb6bbee9a1e38eabeaf81ccc920270f806c9/machines/testing/configuration.nix) being used

### Steps to reproduce

1. Boot a vm using one of the 18.03.132155.b50443b5c4a isos (UEFI Mode).
2. Clone this [repo and tree](https://github.com/Wolfereign/nixos-configs/tree/8321bb6bbee9a1e38eabeaf81ccc920270f806c9)
3. run bootstrap.sh
4. select "test" machine (option 4) when prompted  (this is setup for hyper-v so you may need to fix the hardware-configuration.nix back to the default one generated).
5. Observer error after installation finishes

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
https://user-images.githubusercontent.com/5723368/39402986-1aac6518-4b2c-11e8-80ae-f11219f6ab6d.PNG

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39665
