From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GDM doesn't unlock the GNOME keyring
Date: Fri, 13 Jan 2017 16:29:13 +0000
Message-ID: <21859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21859
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GDM's PAM modules are currently built so that the password stack of the keyring PAM module get loaded *before* a password input module is loaded, which results in the keyring never being unlocked automatically.

### Steps to reproduce

1. Log in with GDM
2. Try to use an application that has its password stored in GNOME keyring
3. It will ask you for the unlock password

## Technical details

* System: 16.09.git.fd1dbe5 (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 16.09.1465.fd1dbe5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21859
