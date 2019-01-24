From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mediathekview depends on OracleJRE
Date: Thu, 24 Jan 2019 22:22:05 +0000
Message-ID: <54560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54560
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

No. I don't want to do that!

I just want to use some program written in java.

Could we use a different java variant by default?

Or is this a special case of mediathekview?

/cc maintainers @Moredread @chaoflow.

### Steps to reproduce

```
[root@imac:~]$ nix-env -i mediathekview -f /home/davidak/nixpkgs
warning: there are multiple derivations named 'mediathekview-13.2.1'; using the first one
installing 'mediathekview-13.2.1'
error: You must accept the Oracle Binary Code License Agreement for Java SE at
https://www.oracle.com/technetwork/java/javase/terms/license/index.html
by setting nixpkgs config option 'oraclejdk.accept_license = true;'
```

## Technical details

My nixpkgs is on branch staging.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.16, NixOS, 19.03.git.8291376 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-18.09.1829.0396345b794, nixos-hardware, nixos-unstable-19.03pre164715.201d739b0ff"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54560
