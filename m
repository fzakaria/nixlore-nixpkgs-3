From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swift: cannot import Foundation
Date: Sun, 31 Mar 2019 12:36:50 +0000
Message-ID: <58614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58614
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`import Foundation` in a REPL of Swift 4.2.3 results in `error: could not build C module 'CoreFoundation'`. It worked with Swift 4.1 in NixOS 18.09.

### Steps to reproduce

https://gist.github.com/taku0/b1e7bf8c10da6b780ad0812442591b47

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.109, NixOS, 18.09.2436.395a543f360 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2436.395a543f360"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58614
