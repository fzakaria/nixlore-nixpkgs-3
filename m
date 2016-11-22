From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Service file for avahi-daemon isn't created in container
Date: Tue, 22 Nov 2016 18:44:13 +0000
Message-ID: <20633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20633
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried enabling `services.avahi` in container. Service file wasn't created (so no daemon even tried to start)
It is really, really odd.

### Steps to reproduce

```
$ cat avahi-cont.nix
{
          services.avahi = {
            enable = true;
            nssmdns = true;
            hostName = "phab";
            publish.addresses = true;
            publish.domain = true;
            publish.enable = true;
            publish.userServices = true;
            publish.workstation = true;
          };
}
$ sudo env NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-16.09.tar.gz nixos-container create avahi-test --config-file avahi-cont.nix --auto-start
$ sudo nixos-container start avahi-test
$ sudo nixos-container root-login avahi-test
[root@avahi-test:~]# systemctl -a | grep -i avahi
[root@avahi-test:~]#
```

Note, that I have avahi enabled on host with very similar config (hostName differs). I had problems with avahi not starting, but avahi not existing while explicitly configured - it's unbelievable...

## Technical details

* System: nixos-16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20633
