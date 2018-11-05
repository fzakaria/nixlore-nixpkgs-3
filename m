From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: allowUnfreePredicate: example don't work
Date: Mon, 05 Nov 2018 01:53:00 +0000
Message-ID: <49774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49774
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The example from the doc produces this error:
`error: undefined variable 'elem' at /root/nixos/profiles/desktop.nix:24:34
`

My config:
```
  nixpkgs.config = {
    allowUnfreePredicate = (pkg: elem (builtins.parseDrvName pkg.name).name [ "flashplayer" "vscode" ]);
  };
```

https://nixos.org/nixpkgs/manual/#sec-allow-unfree

It would be nice if this setting would be more intuitive to use, like:

```
  nixpkgs.config = {
    allowUnfreePackages = [ "flashplayer" "vscode" ];
  };
```

### Steps to reproduce



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.162, NixOS, 18.09.git.06fb025 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.1023.06fb0253afa, nixos-hardware, nixos-unstable-19.03pre156996.c70ad805d21"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49774
