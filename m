From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Many Travis tests are failing due to xen not working on i686
Date: Fri, 10 Mar 2017 06:38:55 +0000
Message-ID: <23690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23690
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Here is an example but there are loads more:
https://travis-ci.org/NixOS/nixpkgs/jobs/209637602

```
Package ‘xen-4.5.5’ in ‘/home/travis/build/NixOS/nixpkgs/pkgs/applications/virtualization/xen/generic.nix:210’ is not supported on ‘i686-linux’, refusing to evaluate.

a) For `nixos-rebuild` you can set

  { nixpkgs.config.allowBroken = true; }

in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add

  { allowBroken = true; }

to ~/.config/nixpkgs/config.nix.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23690
