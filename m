From: "teburd" <teburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome 3.20 Seahorse or Terminal SSH agent broken
Date: Wed, 10 Aug 2016 20:27:15 +0000
Message-ID: <17648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17648
X-GitHub-Login: teburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Seahorse appears to not store passphrases for ssh keys (this works well on other distros) such that whenever ssh'ing to a remote host for the first connect, even with the keyring unlocked, I have to enter my ssh key passphrase
### Steps to reproduce

Create an ssh key with passphrase using ssh-keygen, attempt to ssh to a remote host using key auth after your keyring is already open and has the ssh-key listed, get a pop up asking for the ssh key passphrase
## Technical details
- System:  16.09pre88063.43da8b1 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre88063.43da8b1"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17648
