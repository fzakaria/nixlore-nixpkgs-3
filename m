From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow root login with password into installation image
Date: Fri, 25 Nov 2016 16:22:38 +0000
Message-ID: <20718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20718
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I was trying to get access to a nixos installer image via ssh. However I'm not able to login even after enabling sshd and setting a password.

I assume by setting `permitRootLogin = "yes";` for the generated installer ISO would allow to enable SSH via the steps described below would be an improvement.

### Steps to reproduce

1. boot the nixos installation iso for 17.03-pre
2. enable sshd with `systemctl start sshd`
3. set a password for root with `passwd`
4. try to login from another machine via `ssh root@your-machine.local`
5. login is not possible with the password set.

## Technical details

* System: NixOS 17.03pre95306.a24728f (Gorilla)nix
* Nix version: 1.11.4
* Nixpkgs version: -

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20718
