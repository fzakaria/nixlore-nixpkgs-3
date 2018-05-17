From: "mlieberman85" <mlieberman85@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container destroy gives incorrect error if not running with super user privileges
Date: Thu, 17 May 2018 23:19:19 +0000
Message-ID: <40709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40709
X-GitHub-Login: mlieberman85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`nixos-container destroy` gives incorrect error if not running with super user privileges.

It gives following error:
`nixos-container: cannot destroy declarative container (remove it from your configuration.nix instead)`

I would expect it to give a permissions error. It looks like this happens when trying to test write permission on the containers conf.

See: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/virtualization/nixos-container/nixos-container.pl#L285-L287

### Steps to reproduce
As unprivileged user with sudo permissions:
```
sudo nixos-container create test
nixos-container destroy test
```

## Technical details
nixos-version - 18.03.131792.becbe4dbe16 (Impala)

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131792.becbe4dbe16 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40709
