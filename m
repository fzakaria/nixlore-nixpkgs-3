From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yubico-manager-qt can't find ykpers lib
Date: Wed, 29 May 2019 08:53:28 +0000
Message-ID: <62210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62210
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Can't configure yubikey OTP with `yubikey-manager-qt`, a small red square appear at the bottom of the screen when getting to the OTP page.

```
$LC_ALL=C ykman-gui --log-level DEBUG
[...]
2019-05-29T10:41:04+0200 ERROR [yubikey.wrapped:64] Uncaught exception
Traceback (most recent call last):
  File "qrc:///py/yubikey.py", line 49, in wrapped
    return f(*args, **kwargs)
  File "qrc:///py/yubikey.py", line 255, in slots_status
    with self._open_otp_controller() as controller:
  File "qrc:///py/yubikey.py", line 139, in _open_otp_controller
    'Could not find the "ykpers" library. Please ensure that '
Exception: Could not find the "ykpers" library. Please ensure that YubiKey Manager was installed correctly.
```

I am guessing the issue comes from https://github.com/NixOS/nixpkgs/commit/703e8763d5d0eca99e0d86c22f4d863b903fbb0f#diff-9105fd92b2a32108e337391d7b9a23bbL53.
### Steps to reproduce
1. Start `yubikey-manager-qt`
2. Connect a yubikey
3. Got to the page Applications -> OTP


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.45, NixOS, 19.03.172745.37698198717 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172745.37698198717, nixos-hardware, nixos-unstable-19.09pre180241.971b731fc18"`
 - channels(bricewge): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
- YubiKey Manager 1.1.1

@avdv @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62210
