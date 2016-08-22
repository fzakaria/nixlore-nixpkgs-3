From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 16.03 dropbear initrd not seeing keys
Date: Mon, 22 Aug 2016 23:57:05 +0000
Message-ID: <17927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17927
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have an encrypted root system.  I am using grub to boot it. I tried to enable remote unlocking.  I feel like I am missing something simple but I can't figure it out for the life of me.
my config

```
boot.initrd.network.enable= true;
boot.initrd.network.ssh.enable = true;
boot.initrd.network.ssh.port=2000;
boot.initrd.network.ssh.authorizedKeys=[ "my public rsa key" ];
boot.initrd.network.ssh.hostRSAKey = "/etc/ssh/dropbear_rsa_host_key";
boot.initrd.network.ssh.hostECDSAKey = "/etc/ssh/dropbear_ecdsa_host_key";
boot.initrd.network.ssh.hostDSSKey = "/etc/dropbear/dropbear_dss_host_key";
```

There are keys there but the build initrd doesnt seem to do anything with this, when i boot it says that no key was at those three locations, meaing i assume they werent copied into the initrd 
### Steps to reproduce

install grub, build an initrd with this config, reboot to see error message.
## Technical details

16.03.1242.c5cbda2 (Emu)
nix-env (Nix) 1.11.2
"16.03.1242.c5cbda2"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17927
