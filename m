From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant fails to load when component doesn't have dependencies
Date: Thu, 24 May 2018 15:32:43 +0000
Message-ID: <41028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41028
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Before HA 0.69, the upstream requirements file listed ```notify.matrix``` however since 0.69 that is no longer the case. As a consequence when trying to add a matrix notifier, things will fail with:

```
error: attribute 'notify.matrix' missing, at /home/peter/src/active/nixpkgs_unstable/pkgs/servers/home-assistant/default.nix:69:28
```

Adding in a dummy like this in ```component-packages.nix``` makes things work again:

```
    "notify.matrix" = ps: with ps; [  ];
```

Cc: @dotlambda 

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.9, NixOS, 18.09.git.3864e6e9515M (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `""`
 - channels(peter): `""`
 - nixpkgs: `/home/peter/src/active/nixpkgs_unstable`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41028
