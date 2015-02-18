From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos containers fail to start
Date: Wed, 18 Feb 2015 11:25:15 +0000
Message-ID: <6430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6430
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a nixos container declaratively:

```
{ lib, pkgs, config, ... }:

let
  pypkgs = pkgs.python27Packages;
in
{
  containers.prime1 = {
    privateNetwork = true;
    hostAddress = "10.0.0.1";
    localAddress = "10.0.0.2";

    config = { config, pkgs, ... }:
      {
        systemd.services.prime = {
          wantedBy = [ "multi-user.target" ];

          serviceConfig = {
            ExecStart = "${pypkgs.python} -m SimpleHTTPServer";
          };
        };
      };
  };
}
```

Did a nixos-rebuild and then from journalctl:

```
Feb 18 11:20:37 nixos systemd[1]: Starting Container 'prime1'...
Feb 18 11:20:37 nixos container prime1[7701]: /nix/store/1klvgi1v9ycfbsrndimq3h19wr4z4akb-unit-script/bin/container@-start: line 24: /nix/var/nix/profiles/per-container/prime1/system/system: No such file or directory
Feb 18 11:20:37 nixos container prime1[7701]: Spawning container prime1 on /var/lib/containers/prime1.
Feb 18 11:20:37 nixos container prime1[7701]: Press ^] three times within 1s to kill container.
Feb 18 11:20:37 nixos systemd-machined[7632]: New machine prime1.
Feb 18 11:20:37 nixos container prime1[7701]: /etc/localtime does not point into /usr/share/zoneinfo/, not updating container timezone.
Feb 18 11:20:37 nixos container prime1[7701]: /nix/store/4akd4ll5v5mwx2aidzj06a848bbl3rrm-container-init: line 19: /nix/var/nix/profiles/system/init: No such file or directory
Feb 18 11:20:37 nixos systemd-machined[7632]: Machine prime1 terminated.
Feb 18 11:20:37 nixos container prime1[7701]: Container prime1 failed with error code 1.
Feb 18 11:20:37 nixos systemd[1]: container@prime1.service: main process exited, code=exited, status=1/FAILURE
Feb 18 11:20:37 nixos container prime1[7710]: Could not kill machine: No machine 'prime1' known
Feb 18 11:20:37 nixos systemd[1]: Failed to start Container 'prime1'.
Feb 18 11:20:37 nixos systemd[1]: Unit container@prime1.service entered failed state.
Feb 18 11:20:37 nixos systemd[1]: container@prime1.service failed.
```

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6430
