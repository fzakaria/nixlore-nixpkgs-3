From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LXC seems fail to build with systemd
Date: Tue, 15 Dec 2015 04:50:20 +0000
Message-ID: <11729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11729
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
make[4]: Entering directory '/home/pashev/tmp/nix-build-lxc-1.1.3.drv-1/lxc-lxc-1.1.3-src/config/init/systemd'
make[5]: Entering directory '/home/pashev/tmp/nix-build-lxc-1.1.3.drv-1/lxc-lxc-1.1.3-src/config/init/systemd'
 /nix/store/qawmaicxcljwd25gsq9dqbw7c3q7hjmi-coreutils-8.24/bin/mkdir -p '/nix/store/a8dkxar1lh5xr8n8vfrj6fpzykxcbja0-lxc-1.1.3/libexec/lxc'
 /nix/store/qawmaicxcljwd25gsq9dqbw7c3q7hjmi-coreutils-8.24/bin/install -c lxc-devsetup lxc-apparmor-load '/nix/store/a8dkxar1lh5xr8n8vfrj6fpzykxcbja0-lxc-1.1.3/libexec/lxc'
/nix/store/qawmaicxcljwd25gsq9dqbw7c3q7hjmi-coreutils-8.24/bin/mkdir -p /nix/store/nmvg33m7xsd687wh6figf5hgiw1bj2qc-systemd-217/lib/systemd/system
/nix/store/qawmaicxcljwd25gsq9dqbw7c3q7hjmi-coreutils-8.24/bin/mkdir: cannot create directory '/nix/store/nmvg33m7xsd687wh6figf5hgiw1bj2qc-systemd-217/lib/systemd/system': Permission denied
Makefile:561: recipe for target 'install-systemd' failed
make[5]: *** [install-systemd] Error 1
```

UPDATE:
I'm running Nix store on Debian. LXC's configure detects Debian, thinks it uses systemd (it does) and tries to install systemd files... into Nix's systemd.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11729
