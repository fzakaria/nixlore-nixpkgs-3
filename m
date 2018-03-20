From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gsmartcontrol 0.8.7 -> 1.1.3 version bump needed, current package broken.
Date: Tue, 20 Mar 2018 12:54:47 +0000
Message-ID: <37444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37444
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
True issue: gsmartcontrol package needs version bump. Current version in 18.03 is from 2012 and does not support policykit/pkexec, hence failing to launch if none of the old gui "sudo" methods are installed.

-- -- -- --
**Original header for the record**: "Gsmartcontrol must implement pkexec method instead, currently requires legacy packages."

**Original issue for the record**:  
Currently gsmartcontrol is installed with a desktop file,  that launches it with user priviledges.
However root access for smartcontrol (smartmontools) to access hardware readouts like SMART table.

The desktop file in (/run/current-system/sw/share/applications/gsmartcontrol.desktop) calls the "/nix/store/0bk3hs34mwa8ss1q8w31cn2a6q5zj999-gsmartcontrol-0.8.7/bin/gsmartcontrol-root", which is a script that tries to guess the graphical "sudo" method.

However, the correct way is to invoke "pkexec" as its present by default and is current preferred way(?). Thus this application will need [policykit custom action](https://unix.stackexchange.com/questions/203136/how-do-i-run-gui-applications-as-root-by-using-pkexec)  and either gsmartcontrol-root should be modified with additional pkexec method (i think its a more flexible way), or completely replaced with pkexec method.

There is third way - to add requirement for gui-based sudo as dependency.

### Steps to reproduce
$ nix-env -i gsmartcontrol
launch gsmartcontrol from gui menu.


## Technical details
- system: `"x86_64-linux"`
 - host os: `Linux 4.14.27, NixOS, 18.03pre131327.0e7c9b32817 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03pre131327.0e7c9b32817, nixos17.09-17.09.3159.c665fcca9e7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37444
