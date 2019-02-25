From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Playonlinux complains about OpenGL and jq
Date: Mon, 25 Feb 2019 19:47:23 +0000
Message-ID: <56381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56381
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've tried running `playonlinux` recently and got the following messages:

```
Playonlinux is unable to find 32 bits OpenGL libraries

You might encounter problems with your games
```

```
Playonlinux is unable to find 64 bits OpenGL libraries

You might encounter problems with your games
```

```
Playonlinux cannot find jq (from jq)

You should install it to use Playonlinux
```

POL couldn't download wine versions nor create the virtual drivers.

### Steps to reproduce

I've just added `playonlinux` to `configuration.nix`.

## Technical details

The last issue seemed easy enough to solve, I've added `jq` to the playonlinux derivation, now it's able to fetch wine versions e create the drives (the last annoying message does not show up anymore), however, some errors occur while installing applications.

Outputs of `nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.11, NixOS, 19.03pre170287.19eedaf867d (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2pre6600_85488a93`
 - channels(root): `"nixos-19.03pre170287.19eedaf867d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56381
