From: "FaustXVI" <FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Maven seems to fork with the jre instead of the jdk
Date: Sun, 18 Dec 2016 23:27:10 +0000
Message-ID: <21275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21275
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nixos' maven seems to fork with the jre instead of the jdk. This results in not having jdk tools available in test code.

### Steps to reproduce

clone this repo https://github.com/FaustXVI/nixos-maven-break
run `mvn test`

### Workaround

Use maven `forkcount` to 0.
Or explicitly set the right jvm on the command line with `mvn -Djvm=$(which java) verify`

## Technical details

* System: NixOS: 16.09.1272.81428dd
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.1272.81428dd"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21275
