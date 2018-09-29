From: "ShiroDN" <ShiroDN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-unstable - luks ssh unlock bug
Date: Sat, 29 Sep 2018 17:09:38 +0000
Message-ID: <47529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47529
X-GitHub-Login: ShiroDN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If I try to remotely unlock luks devices in stage 1 through ssh on unstable (19.03pre) it couses this error :
```
[tomas@w0:~]$ ssh root@192.168.12.123 -p 2222
~ # cryptsetup-askpass 
Passphrase for /dev/vda2: 
cat: can't open '/crypt-ramfs/device': No such file or directory
Passphrase for : 
Connection to 192.168.12.123 closed by remote host.
Connection to 192.168.12.123 closed.
```
But on 18.09beta output is:
```
[tomas@w0:~]$ ssh root@192.168.12.123 -p 2222
~ # cryptsetup-askpass 
Passphrase for /dev/vda2: 
Waiting 10 seconds for LUKS to request a passphrase...........
Connection to 192.168.12.123 closed by remote host.
Connection to 192.168.12.123 closed.
```

In the end it unlocks devices successfully in both cases, but in first case you are not sure if you entered right password or not, because it shows row `Passphrase for : ` immediately after you enter the password without waiting 10 seconds like it does in second case. I tried to figure it out what is causing it and I think this error is caused by commit 8ab4cbdac337525c76d00fb14ffc30b1f9fbb79b


### Steps to reproduce
1. create luks encrypted devices
2. add initrd luks unlock config to `/etc/nixos/configuration.nix`:
   Example:
```
   boot.initrd.luks.devices = [
    {
      name = "roota";
      device = "/dev/vda2";
    }
    {
      name = "rootb";
      device = "/dev/vdb2";
    }
  ];
```
3. enable initrd ssh access
4. Try to unlock devices through ssh in initrd stage 1 on unstable (19.03pre) vs 18.09 with command `cryptsetup-askpass`




## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.72, NixOS, 19.03pre153873.b7069ecbd66 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(root): `"nixos-19.03pre153873.b7069ecbd66"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47529
