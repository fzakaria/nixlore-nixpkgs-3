From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon session crash after lock or suspend with multi-monitors
Date: Tue, 23 Apr 2019 09:57:46 +0000
Message-ID: <60082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60082
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have this problem on a Lenovo Thinkpad L470, but not on a Thinkpad X230 or custom gaming PC.
I had issues with X11 sessions before on this device, see https://github.com/NixOS/nixpkgs/issues/44344.

See the log full of errors: https://gist.github.com/davidak/d2de7f9ef515755db76f3b61b102b664

And video: https://peertube.social/videos/watch/2c9d8be7-3adb-48ae-a874-799fd9804dd2

cc @worldofpeace 

### Steps to reproduce

1. lock or suspend session
2. when locked, the screen get on again after 2 seconds
3. you login again, screen get black shortly and login screen is shown again
3. i can't type in password field, only click on "login" without password. it is wrong obviously
4. then i can type in a password again and get a new session. my former session is crashed

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.03.172312.330b9fac600 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172312.330b9fac600, nixos-hardware, nixos-unstable-19.09pre176329.d2602779281"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60082
