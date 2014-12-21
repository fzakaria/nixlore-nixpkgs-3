From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] modules: Add mkSinkUndeclaredOptions.
Date: Sun, 21 Dec 2014 13:58:11 +0000
Message-ID: <5421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5421
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option is made to create a Sink option which can accept anything and ignores everything.  An error is thrown if one of the module attempt to read anything out of it.  An error is also thrown by the module system if other option declarations are made either at the depth or deeper inside this option:

```
# Add systemd = mkSinkUndeclaredOptions {}; in installer/tools/tools.nix
$ nixos-option systemd
error: The option `systemd' in `/home/nicolas/nixos-dev/nixpkgs/nixos/modules/installer/tools/tools.nix' is a prefix of options in `/home/nicolas/nixos-dev/nixpkgs/nixos/modules/testing/service-runner.nix'.
```

This is convenient for cases where one person might want to add another option with an identical prefix.
This is also convenient for ignoring option which are made for another module-set (sal / NixOS / NixUP / …)

cc: @offlinehacker

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5421
base-commit: 86213a1f237426bb25b63f2584e3c1c7f34586a2
