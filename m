From: "typedfern" <typedfern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gimp plugin "resynthesizer2" is not actually installed
Date: Fri, 03 May 2019 05:32:34 +0000
Message-ID: <60834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60834
X-GitHub-Login: typedfern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing the gimpPlugins.resynthesizer2 package does not result in a working plugin; the python scripts are installed, but not the two native executables it depends on (called "resynthesizer" and "resynthesizer"

### Steps to reproduce

Try to install the package "gimpPlugins.resynthesizer2".

Expected result:
There should be a few new menu options in the Gimp, amongst them "Filter -> Enhance -> Heal Selection..."

Actual result:
No new menu options; python scripts cannot find the executables.

Possible solution:

I made it work by creating a derivation that adds a the following postInstall:

postInstall = "installPlugins src/resynthesizer/resynthesizer src/resynthesizer-gui/resynthesizer_gui";


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.90, NixOS, 18.09.1806.928ff62213b (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(cable): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60834
