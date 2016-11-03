From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-nspawn does not work with debootstrap created systems
Date: Thu, 03 Nov 2016 01:40:58 +0000
Message-ID: <20116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20116
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When you try to start with systemd-nspawn a system that you did create with debootstrap before it does not quit with the following error:

> Cannot be run in a chroot() environment.
> Freezing execution.

I have to add that I tested it only with a modified build of debootstrap that uses the ubuntu version of debootstrap and a ubuntu image, but on the mailing list @garbas did say that it did not work with a debian image and I guess the normal bootstrap command, too:

> if nothing i can confirm your
> error that running debian/ubuntu via debootstrap and systemd-nspawn
> fails with error you provided.


### Steps to reproduce

1. debootstrap-ubuntu --no-check-gpg xenial ubuntu  (thats what I did normal debootstrap with debian should be the same)
2. sudo systemd-nspawn -b -D ubuntu/

* here is my debootstrap variant: https://github.com/spiderbit/nixpkgs/tree/debootstrap-ubuntu
## Technical details

* System: 16.09.877.5b08a40 (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.877.5b08a40"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20116
