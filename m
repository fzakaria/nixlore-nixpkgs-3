From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt-guests.sh: unable to connect to libvirt
Date: Sun, 30 Jun 2019 12:51:58 +0000
Message-ID: <63950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63950
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On shutdown, the error prevents my system from properly shutting down, requiring a hard shutdown. Don't actually know if this is what's blocking my system from shutting down since it "exits", but setting `virtualisation.libvirtd.enable = false` gets me a clean shutdown.

The logs I can spot pertaining to libvirt.
```
Jun 29 17:45:18 nixos systemd[1]: Reloading.
Jun 29 17:45:18 nixos systemd[1]: libvirtd.service: Current command vanished from the unit file, execution of the command list won't be resumed.
Jun 29 17:45:18 nixos systemd[1]: libvirt-guests.service: Current command vanished from the unit file, execution of the command list won't be resumed.
Jun 29 17:45:18 nixos systemd[1]: Stopped target Remote File Systems.
Jun 29 17:45:18 nixos systemd[1]: Stopped target Local File Systems.
Jun 29 17:45:18 nixos systemd[1]: Stopped target virt-guest-shutdown.target.
Jun 29 17:45:18 nixos systemd[1]: Stopping libvirtd.service...
Jun 29 17:45:18 nixos .libvirtd-wrapp[27257]: internal error: Child process (/nix/store/dqswl7i664qvr89dlc1vfypn8jwpfkm4-iptables-1.8.3/bin/ebtables --concurrent -L) unexpected fatal signal 15
Jun 29 17:45:18 nixos systemd[1]: libvirtd.service: Succeeded.
Jun 29 17:45:18 nixos systemd[1]: Stopped libvirtd.service.
...
Jun 29 17:45:19 nixos libvirt-guests.sh[651]: Unable to connect to libvirt currently. Retrying .. 10
...
Jun 29 17:45:24 nixos libvirt-guests.sh[651]: Unable to connect to libvirt currently. Retrying .. 5
Jun 29 17:45:25 nixos libvirt-guests.sh[651]: Unable to connect to libvirt currently. Retrying .. 4
Jun 29 17:45:26 nixos libvirt-guests.sh[651]: Unable to connect to libvirt currently. Retrying .. 3
Jun 29 17:45:27 nixos libvirt-guests.sh[651]: Unable to connect to libvirt currently. Retrying .. 2
Jun 29 17:45:28 nixos libvirt-guests.sh[651]: Unable to connect to libvirt currently. Retrying .. 1Can't connect to default. Skipping.
Jun 29 17:45:28 nixos systemd[1]: libvirt-guests.service: Succeeded.
Jun 29 17:45:28 nixos systemd[1]: Stopped libvirt-guests.service.
```

### Steps to reproduce
```
  virtualisation = {
    libvirtd.enable = true;
  };
```


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```markdown
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.15-hardened, NixOS, 19.09.git.5b7e371 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3pre6779_324a5dc9`
 - channels(root): `"nixos-19.09pre182971.a1dd419c1ff"`
 - nixpkgs: `$HOME/Projects/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63950
