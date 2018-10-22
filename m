From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/acme: allowKeysForGroup has no effect after cert is already created
Date: Mon, 22 Oct 2018 22:04:10 +0000
Message-ID: <48845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48845
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

1.  Changing `group` or `user` will not do anything till the next round of refresh
2. Even after refresh, changes to `allowKeysForGroup` do not actually propagate. The permissions of the key are not changed. Only of the surrounding directory.

### Steps to reproduce
1. Create a cert with
  `security.acme.certs.<name>.group = "hello";`
2. Now change to : `security.acme.certs.<name>.group = "world";`
2.  Afterwards add `security.acme.certs.<name>.allowKeysForGroup =true;`
3.  Observe that the owner is still `hello` and that there are no group read permissions yet
4. Even after manually refreshing by calling the timer manually, the `group` did change, by the  permission bits still not allow read access to `group` even if `allowKeysForGroup` is set

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48845
