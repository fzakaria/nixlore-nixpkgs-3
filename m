From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerd fails to find containerd
Date: Sat, 10 Nov 2018 13:39:32 +0000
Message-ID: <50170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50170
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Try to enable docker, whether manually or on boot. Might just be because I'm on 4.20-rc1, since virtualbox also doesn't work. 

journalctl -xe
```
...
Nov 10 08:34:06 nixos dockerd[30351]: Failed to start containerd: exec: "containerd": executable file not found in $PATH
Nov 10 08:34:06 nixos systemd[1]: docker.service: Main process exited, code=exited, status=1/FAILURE
Nov 10 08:34:06 nixos systemd[1]: docker.service: Failed with result 'exit-code'.
Nov 10 08:34:06 nixos systemd[1]: Failed to start Docker Application Container Engine.
-- Subject: Unit docker.service has failed
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
--
-- Unit docker.service has failed.
--
-- The result is RESULT.
...
```


### Steps to reproduce
```nix
{
  virtualisation = {
    docker = {
      enable = true;
    };
  };
}
```


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.0-rc1, NixOS, 19.03.git.8a8760f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2pre6526_9f99d624`
 - channels(root): `"nixos-19.03pre156996.c70ad805d21"`
 - nixpkgs: `$HOME/Downloads/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50170
