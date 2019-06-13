From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: locate index service don't index binaries
Date: Thu, 13 Jun 2019 15:12:46 +0000
Message-ID: <63086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63086
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Ubuntu
```
[davidak@ethmoid:~]$ docker run -ti --rm debian
root@98bef3f4278e:/# apt update
root@98bef3f4278e:/# apt install locate
root@98bef3f4278e:/# updatedb       
root@98bef3f4278e:/# locate -eir "/bash$"
/bin/bash
/usr/share/doc/bash
/usr/share/lintian/overrides/bash
/usr/share/menu/bash
```

I expect to find bash binary also on NixOS, but output is empty.

```
[admin@target1:~]$ locate -eir "/bash$"

```

bash is an symlink to `/nix/store` which is excluded from index
```
[root@target1:~]# which bash
/run/current-system/sw/bin/bash
```

Does locate not index symlinks? Maybe it could follow them?

### Steps to reproduce

Add this lines to `configuration.nix`:
```
  # Install locate, build database at 2:15 AM every day
  environment.systemPackages = with pkgs; [ findutils ];
  services.locate.enable = true;
```

Run:

```
[admin@target1:~]$ locate -eir "/bash$"

```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.46, NixOS, 19.03.172758.36516712916 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63086
