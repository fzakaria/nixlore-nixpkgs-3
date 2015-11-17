From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch on LiveCD needs CI
Date: Tue, 17 Nov 2015 12:11:13 +0000
Message-ID: <11091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11091
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nixos-rebuild switch` or `nixos-rebuild switch --upgrade` at boot-up of a fresh LiveCD gives back:

```
downloading Nix expressions from ‘https://nixos.org/releases/nixos/15.09/nixos-15.09.706.45128de//nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/6vi87s24avbaryb46pbwpb9ly6m3rslv-unit-polkit.service.drv
  /nix/store/8yq9sfxbhg25mcg5wncr23pgnnkn6r5d-unit-dbus.service.drv
  /nix/store/2s5hfk5jw4q7lpcja49jvs39khv8vfxa-system-units.drv
  /nix/store/zlq9ipfm40mbpaqrx0x9d2i97207crmw-nixos-15.09.706.45128de.drv
  /nix/store/aggw51mrm37bhm4p1l8ki8s6w4qb4p4k-local-cmds.drv
  /nix/store/5jmgsc5hd87cqixb7n27niza9rrm83af-stage-2-init.sh.drv
  /nix/store/m1wfaa7imnipldswyp1j9yq2k6r82abg-etc.drv
  /nix/store/snnizglbw49p83nlxkkixaigdr9b5b0c-nixos-15.09.706.45128de.drv
building path(s) ‘/nix/store/l7njqrvibrq7ynnx2z7gjfh8lbk1zzmn-unit-dbus.service’
building path(s) ‘/nix/store/g1xbpwkc7agbfkcvs3fbz8rqwcsn4zk7-nixos-15.09.706.45128de’
ln: failed to create symbolic link '/nix/store/g1xbpwkc7agbfkcvs3fbz8rqwcsn4zk7-nixos-15.09.706.45128de/nixos/nixpkgs/.': File exists
builder for ‘/nix/store/zlq9ipfm40mbpaqrx0x9d2i97207crmw-nixos-15.09.706.45128de.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/aggw51mrm37bhm4p1l8ki8s6w4qb4p4k-local-cmds.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/x6bkgp4lxm4dcpmh8igzp362wiq9ny89-unit-polkit.service’
cannot build derivation ‘/nix/store/5jmgsc5hd87cqixb7n27niza9rrm83af-stage-2-init.sh.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/snnizglbw49p83nlxkkixaigdr9b5b0c-nixos-15.09.706.45128de.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/snnizglbw49p83nlxkkixaigdr9b5b0c-nixos-15.09.706.45128de.drv’ failed
```

This happened a couple weeks back too on a previous LiveCD version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11091
