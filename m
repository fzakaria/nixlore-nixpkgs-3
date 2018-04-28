From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openjdk appears to conflict with kotlin
Date: Sat, 28 Apr 2018 08:02:58 +0000
Message-ID: <39641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39641
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't add OpenJDK 8 to my environment due to a collision. I'm not sure if this is intended behaviour, if I'm not doing something right/not understanding something, or if this is truly an issue. Any help would be appreciated.

```
installing 'zulu1.8.0_121-8.20.0.5'
building '/nix/store/[...]-user-environment.drv'...
error: collision between '/nix/store/70wxny0rgpgqv4lyvmq49cm1q38kk3vj-kotlin-1.2.40/license' and non-directory '/nix/store/3sxincm3w7p544pnrfwh2xbj81ywn3md-zulu1.8.0_121-8.20.0.5/LICENSE'
builder for '/nix/store/[...]-user-environment.drv' failed with exit code 1
error: build of '/nix/store/[...]-user-environment.drv' failed
```

### Steps to reproduce

Install Nix via `curl https://nixos.org/nix/install | sh` on macOS 10.13.4, then:

```bash
$ nix-env -iA nixpkgs.kotlin
$ nix-env -iA nixpkgs.openjdk
```

## Technical details

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.5.0, macOS 10.13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixpkgs-18.09pre138170.7ab91da9299"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39641
