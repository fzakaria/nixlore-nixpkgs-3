From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strange newline in output of nix-env, and nix-build
Date: Sun, 18 Jun 2017 03:46:45 +0000
Message-ID: <26685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26685
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Recently, I notice that sometime console output of `nix-env` and/or `nix-build` have something like this

    %

    T
    o
    t
    a
    l

full log can be found [here](https://github.com/NixOS/nixpkgs/files/1082887/nl.txt)

### Steps to reproduce

Not sure if it can reproduce, the above example is form `nix-env -iA nixos.arp-scan`

    $ echo $TERM && echo $PS1
    xterm-termite
    [\u@ \w] \n$

The problem is just occurred recently, I don't remember change any thing.

## Technical details

* System: NixOS: 17.09pre108553.0011f9065a (Hummingbird)
* Nix version: nix-env (Nix) 1.12pre5350_7689181e
* Nixpkgs version: "17.09pre108553.0011f9065a"
* Sandboxing enabled:  build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26685
