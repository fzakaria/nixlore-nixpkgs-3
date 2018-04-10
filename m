From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Container private networking not working when hardened profile is enabled
Date: Tue, 10 Apr 2018 09:03:12 +0000
Message-ID: <38676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38676
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Container start fails with privateNetwork = true; Does start when sharing host network.


### Steps to reproduce

```
        containers.gitlab =
		  { config =
		      { config, pkgs, ... }:
		      { services.openssh.enable = true;
		        services.openssh.ports = [ 3344 ];
		      };
		        privateNetwork = true;
			    hostAddress = "192.168.100.10";
			    localAddress = "192.168.100.11";
		  };
```

```
$ sudo nixos-container start gitlab
Job for container@gitlab.service failed because the control process exited with error code.
See "systemctl status container@gitlab.service" and "journalctl -xe" for details.
/run/current-system/sw/bin/nixos-container: failed to start container
$ systemctl status container@gitlab.service
Failed to add new veth interfaces (ve-gitlab:host0): Operation not supported
... failed
```
## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131807.489a14add9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03.131807.489a14add9a"`
 - channels(ac): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38676
