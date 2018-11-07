From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fprintd-enroll can't use fprintd.conf
Date: Wed, 07 Nov 2018 15:10:22 +0000
Message-ID: <49872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49872
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi,
I try to use my fingerprint reader on a Thinkpad T440p under Nixos 18.09 but there is a problem with the fprintd.conf

```
fprintd[15259]: Could not open fprintd.conf: No such file or directory
user 'victor' claiming the device: 0
now monitoring fd 15
device 0 claim status 0
start enrollment device 0 finger 7
enroll_stage_cb: result 3
enroll_stage_cb: result 3
```

We can see that fprintd.conf isn't create or usable by fprintd-enroll in this case.

### Steps to reproduce

1. Use fprintd service : 
```
services.fprintd.enable = true;
security.pam.services.login.fprintAuth = true;
security.pam.services.xscreensaver.fprintAuth = true; 
```

2. `fprintd-enroll` 
3. Pass 3 times your finger on the fingerprint reader
4. Check if your fingerprint is save : `fprintd-list`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.932.09195057114 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49872
