From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: protonmail-bridge - impossible to add user without gnome-keyring
Date: Wed, 15 Aug 2018 13:58:27 +0000
Message-ID: <45070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45070
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It's impossible to add a new user in protonmail-bridge 1.0.5

cc @LightDiscord 

### Steps to reproduce

0. Add protonmail-bridge to my nix configuration 
1. Open Desktop-Bridge
2. Click Add Account
3. Fill in the form (username/password)
4. There is a message "Adding account, please wait", then "No accounts added"
5. If I run Desktop-Bridge from the terminal, there is a message :

** Message: 11:04:59.032: Remote error from secret service: org.freedesktop.DBus.Error.UnknownMethod: No such interface „org.freedesktop.Secret.Collection” on object at path /org/freedesktop/secrets/collection/login

I use xfce4 without desktop : 

                desktopManager.xfce = {
                        enable = true;
                        noDesktop = true;
                        enableXfwm = false;
                };

I found a solution by enabling gnome-keyring service and restarting NixOS :

services.gnome3.gnome-keyring.enable = true; 

Should gnome-keyring be added as a dependency to protonmail-bridge ? Is there a different solution?

## Technical details

➜  ~ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                    - system: `"x86_64-linux"`
 - host os: `Linux 4.14.59, NixOS, 18.09.git.6afd19e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(karol): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45070
