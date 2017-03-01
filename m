From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch seems to hang (waiting for a password?)
Date: Wed, 01 Mar 2017 06:04:04 +0000
Message-ID: <23323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23323
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm not quite sure. I occasionally get this behavior where `nixos-rebuild switch` waits for a long time. It prints the "starting the following units" notice and then just sits there. A `ps` reveals a `/nix/store/zs66inz96fpr0kkq0vaq17hdwd4s16ac-systemd-232/bin/systemd-tty-ask-password-agent --watch`, but apparently that doesn't necessarily mean it's waiting for a password. I have no idea what it would be doing though.

### Steps to reproduce

I'm not sure, since I've seen it happen in seemingly disparate situations and not in ways I can reproduce easily. Looking for ideas for how to debug it further.

## Technical details

* System: 17.03.git.6018cf4 (Gorilla)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23323
