From: "CarlosMChica" <CarlosMChica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beancount fails to build since updated to 3.1.6
Date: Tue, 30 Oct 2018 19:27:20 +0000
Message-ID: <49483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49483
X-GitHub-Login: CarlosMChica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `beancount` pkg fails to install since it was upgraded to `3.1.6` in https://github.com/NixOS/nixpkgs/commit/5b91e4abf890641dbf041f02b34d67c239b212a5 due to missing `pytest` dependency with the following message:

> No matching distribution found for pytest

I am not very familiar with python and I am unsure of the nature of this failure. The pkg definition seems to disable running the tests with `doCheck = false;`, but it still requires the `pytest` pkg to build for some reason.

### Steps to reproduce

* `nix-shell -p beancount`
* Adding `beancount` to the system pkgs in `configuration.nix` and trying to build the system.

## Technical details

* OS - Nixos
* Nixpkgs - https://github.com/NixOS/nixpkgs/commit/032a2b3907fe3db59d7d7839c395a01140d1a478

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49483
