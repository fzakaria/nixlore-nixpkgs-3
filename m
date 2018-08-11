From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: no way to suppress root password query in nixos installer
Date: Sat, 11 Aug 2018 16:17:38 +0000
Message-ID: <44906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44906
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Previously one could set mutableUsers to false and suppress the root password in the installer

### Steps to reproduce

in configuration.nix:

    users.mutableUsers = false;
    users.users.root.hashedPassword = "<output of mkpasswd>"

## Technical details

nixos 18.03

clever indicated this was a regression caused by the nixos-install.sh rewrite

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44906
