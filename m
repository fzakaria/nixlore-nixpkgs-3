From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to use nodePackages jsonlint in nix-shell?
Date: Sat, 05 Aug 2017 09:09:24 +0000
Message-ID: <27952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27952
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I try to use `jsonlint` in `nix-shell` (with clone of this repo located at `/nix/nixpkgs`) expect to have `jsonlint` command available in the shell but getting following error:

    $ nix-shell -I nixpkgs=/nix/nixpkgs -p nodePackages.jsonlint
    error: attribute ‘jsonlint’ missing, at (string):1:66
    (use ‘--show-trace’ to show detailed location information)

`nix-env` does not have it too

    $ nix-env -qaP -A nodePackages -f '<nixpkgs>' -I nixpkgs=/nix/nixpkgs | grep -i json
    nodePackages.json                                                                                                   node-json-9.0.6
    nodePackages.json-server                                                                                            node-json-server-0.11.2
    nodePackages.jsontool                                                                                               node-jsontool-7.0.2

There are two `jsonlint` in /nix/nixpkgs/pkgs/development/node-packages

    $ grep jsonlint -r pkgs/development/node-packages/
    pkgs/development/node-packages/node-packages-v6.nix:    "jsonlint-1.5.1" = {
    pkgs/development/node-packages/node-packages-v6.nix:      name = "jsonlint";
    pkgs/development/node-packages/node-packages-v6.nix:      packageName = "jsonlint";
    pkgs/development/node-packages/node-packages-v6.nix:        url = "https://registry.npmjs.org/jsonlint/-/jsonlint-1.5.1.tgz";
    pkgs/development/node-packages/node-packages-v6.nix:    "jsonlint-1.6.2" = {
    pkgs/development/node-packages/node-packages-v6.nix:      name = "jsonlint";
    pkgs/development/node-packages/node-packages-v6.nix:      packageName = "jsonlint";
    pkgs/development/node-packages/node-packages-v6.nix:        url = "https://registry.npmjs.org/jsonlint/-/jsonlint-1.6.2.tgz";
    pkgs/development/node-packages/node-packages-v6.nix:      sources."jsonlint-1.5.1"
    pkgs/development/node-packages/node-packages-v6.nix:      sources."jsonlint-1.6.2"

## Technical details

* System: NixOS: 17.09pre111447.a7c8f5e419 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: "17.09pre111447.a7c8f5e419"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27952
