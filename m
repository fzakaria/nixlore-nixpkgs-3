From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.web-browser-in-haskell needs webkit
Date: Tue, 11 Dec 2018 02:54:28 +0000
Message-ID: <51857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51857
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`web-browser-in-haskell` fails to build. It should probably be removed until `webkitgtk` is deemed secure.


### Steps to reproduce
Add `haskellPackages.web-browser-in-haskell` to packages and nixos-rebuild.
Note, you must not have `webkitgtk` installed to reproduce.

## Technical details
```
error: Package ‘webkitgtk-2.4.11’ in /nix/store/syxm6jgcc0wj2qc7pg6vz44d5s9a42nc-nixos-18.09.1023.06fb0253afa/nixos/pkgs/development/libraries/webkitgtk/2.4.nix:21 is marked as insecure, refusing to evaluate.


Known issues:
 - WSA-2016-0004
 - WSA-2016-0005
 - WSA-2016-0006
 - WSA-2017-0001
 - WSA-2017-0002

You can install it anyway by whitelisting this package, using the
following methods:

a) for `nixos-rebuild` you can add ‘webkitgtk-2.4.11’ to
   `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
   like so:

     {
       nixpkgs.config.permittedInsecurePackages = [
         "webkitgtk-2.4.11"
       ];
     }

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
‘webkitgtk-2.4.11’ to `permittedInsecurePackages` in
~/.config/nixpkgs/config.nix, like so:

     {
       permittedInsecurePackages = [
         "webkitgtk-2.4.11"
       ];
     }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51857
