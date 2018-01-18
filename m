From: "phdoerfler" <phdoerfler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Oracle JDK 8 gets upgraded to Oracle JDK 9 on `nix-env -u`
Date: Thu, 18 Jan 2018 12:04:04 +0000
Message-ID: <34005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34005
X-GitHub-Login: phdoerfler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description & Steps to reproduce

Install Oracle JDK 8:

    $ nix-env -i oraclejdk-8u151

Accept license etc… wait a few days until a new update to 8 is out. Show that no other JDK is installed other than 8:

    $ nix-env -q | grep oracle
    oraclejdk-8u151

Now upgrade all packages:

    $ nix-env -u

nix tries to install oracle JDK *9*:

```
Unfortunately, we cannot download file jdk-9.0.4_linux-x64_bin.tar.gz automatically.
Please go to http://www.oracle.com/technetwork/java/javase/downloads/jdk9-downloads-3848520.html to download it yourself, and add it to the Nix store
using either
  nix-store --add-fixed sha256 jdk-9.0.4_linux-x64_bin.tar.gz
or
  nix-prefetch-url --type sha256 file:///path/to/jdk-9.0.4_linux-x64_bin.tar.gz

```

Since I explicitly installed JDK 8 and not 9 I expect nix to only upgrade JDK 8 to a newer version of JDK 8 (e.g. from `8u151` to `8u161`).

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.77, NixOS, 17.09.2799.d9a2891c32e (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(philipp): `""`
 - channels(root): `"nixos-17.09.2799.d9a2891c32e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34005
