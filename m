From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Option environment.etc files not copied with given mode
Date: Wed, 07 Dec 2016 01:19:39 +0000
Message-ID: <20961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20961
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As in the advertisement, NixOS option `environment.etc.<name>.mode` has description,

    If set to something else than symlink, the file is copied instead of symlinked, with the given file mode.

But, in my case, it isn't. I tried to create many pppd files directly from `/etc/nixos/configuration.nix`, successfully created after `nixos-rebuild` but with wrong mode.

### Steps to reproduce

1. Install package `pppd` : `nix-env -iA nixos.pppd`
2. Write down after usual nixos configuration (I write it nearly at the end, after other configs) exactly like these,
```
environment.etc."huawei-chat" =
  { enable = true;
    text = ''
      TIMEOUT 10
      ABORT "BUSY"
      ABORT "NO CARRIER"
      ABORT "VOICE"
      ABORT "NO DIALTONE"
      ABORT "NO DIAL TONE"
      ABORT "NO ANSWER"
      ABORT DELAYED
      ''' ATZ
      OK AT+COPS?
      OK AT+CSQ
      OK ATE1
      OK AT+CGDCONT?
      OK 'AT+CGDCONT=1,"IP","<isp apn>"'
      OK 'ATQ0 V1 E1 S0=0 &C1 &D2 +FCLASS=0'
      OK 'ATDT <dial-up number>'
      CONNECT ' '
    '';
    mode = "0777";
    target = "ppp/peers/huawei.d/huawei.chat"; };

environment.etc."huawei-script" =
  { enable = true;
    text = ''
      #!/bin/sh
      # a program for dialing up your ISP
      exec chat -v -s -S -f /run/current-system/etc/${environment.etc."huawei-chat".target}
    '';
    mode = "0777";
    target = "ppp/peers/huawei.d/huawei.sh"; };

environment.etc."huawei" =
  { enable = true;
    text = ''
      /dev/ttyUSB0
      38400
      lock
      crtscts
      nodetach
      noipdefault
      connect /run/current-system/etc/${environment.etc."huawei-script".target}
    '';
    mode = "0777";
    target = "ppp/peers/huawei"; };
```
3. Rebuild the config: `sudo nixos-rebuild switch`
4. Cast `pppd call huawei`, it will led to error
```
  sh: /run/current-system/etc/ppp/peers/huawei.d/huawei.sh: Permission denied
  Connect script failed
```
5. Check the permission of above files, it's all symlinks.
```
$ ls /run/current-system/etc/ppp/peers -l
total 16
lrwxrwxrwx 1 root root   54 Jan  1  1970 huawei -> /nix/store/vlx9x8qyh88prqsmly1nlq0gxzqxl5qf-etc-huawei
```
6. Check the permission on /nix/store, it's wrong!
```
$ ls -l /nix/store/df8lzyak3gy3vg9xw8k434gc693f3x4h-etc-huawei-chat
-r--r--r-- 1 root root 285 Jan  1  1970 /nix/store/df8lzyak3gy3vg9xw8k434gc693f3x4h-etc-huawei-chat
```
## Technical details

* System: 16.09.1149.e360c72 (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 16.09.1149.e360c72

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20961
