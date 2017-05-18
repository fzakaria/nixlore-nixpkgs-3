From: "juselius" <juselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSH connection to systemd container freezes
Date: Thu, 18 May 2017 08:53:31 +0000
Message-ID: <25882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25882
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I create a systemd container with ssh enabled, and log in and create a normal user. I can then successfully ssh into the container, but after 15-30 seconds the connection freezes. It's still possible to log in using `nixos-container login foo`, but no matter what I try the ssh connection remains frozen. Any subsequent attempt to ssh into the container just hangs. In fact, waiting 30-60 seconds after starting the container, sshd is already not responding anymore. There is nothing in the system logs (journalctl) on either side, which would give any clue to what is going on.

### Steps to reproduce
```
# nixos-container create foo --config 'services.openssh.enable = true;'
# nixos-container root-login foo
# useradd foo; passwd foo; exit
$ ssh foo@foo
```
## Technical details

* System: NixOS: 17.09pre107265.0afb6d789c (Hummingbird)
* Nix version: 1.11.9
* Nixpkgs version: 17.09pre107265.0afb6d789c
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25882
