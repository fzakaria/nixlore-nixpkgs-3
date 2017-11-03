From: "szicari-farmobile" <szicari-farmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: phantomjs seems to be broken on macOS
Date: Fri, 03 Nov 2017 14:10:18 +0000
Message-ID: <31188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31188
X-GitHub-Login: szicari-farmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
phantomjs segfaults on macOS. This happens through `nix-shell` and `nix-env -i`.


### Steps to reproduce
1. Create a nix-shell with phantomjs:

    ```bash
    nix-shell -p phantomjs
    ```

1. Do anything with it:

    ```bash
    phantomjs --version
    phantomjs --help
    phantomjs
    ```

Segfaults.


## Technical details

* System: macOS Sierra 10.12.6 (16G29)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "18.03pre119245.5cfd049a03"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31188
