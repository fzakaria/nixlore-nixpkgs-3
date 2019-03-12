From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: borgbackup in a container fails with 226/NAMESPACE
Date: Tue, 12 Mar 2019 10:26:16 +0000
Message-ID: <57502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57502
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
borgbackup services in NixOS containers do not work. When starting the service, it fails with a `226/NAMESPACE` error from systemd.

```
Mar 12 10:15:09 nextcloud systemd[1]: Started BorgBackup job nextcloud.
Mar 12 10:15:09 nextcloud systemd[1]: borgbackup-job-nextcloud.service: Main process exited, code=exited, status=226/NAMESPACE
```

This is before the `ExecStart` script is even run.

I am guessing this is because one of the following options in the systemd service:
```
CPUSchedulingPolicy=idle
IOSchedulingClass=idle
PrivateTmp=false
ProtectSystem=strict
ReadWritePaths=/root/.config/borg
ReadWritePaths=/root/.cache/borg
```

### Steps to reproduce
Create a declarative NixOS container with a borgbackup service in it:
```
{
  containers.nextcloud = {
    config = { config, pkgs, lib, ... }: {
      services.borgbackup.jobs."nextcloud" = {
        ...
      };
    };
  };
}
```



## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.105, NixOS, 19.09pre-git (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/zdd7yd2pmqra6ylnzka5r2klpkr07rc1-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57502
