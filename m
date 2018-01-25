From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.interfaces.<name?>.virtualType: Documentation does not match implementation
Date: Thu, 25 Jan 2018 15:33:45 +0000
Message-ID: <34258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34258
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Documentation states that it accept null, but while it accepts null, it doesn't work.
```
networking.interfaces.<name?>.virtualType
         The explicit type of interface to create. Accepts tun or
         tap strings. Also accepts null to implicitly detect the
         type of device.

         Type: null or one of "tun", "tap"

         Default: null
```
Output:
```
myvirtual-netdev-start[1234]: You failed to specify a tunnel mode
```
### Steps to reproduce
Specify virtualType to be `null` in a virtual by not specifying it:
```
        networking.interfaces.myvirtual = {
         ip4 = [{address = "10.0.0.1"; prefixLength = 24;}];
         virtual = true;
         };
````

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.4, NixOS, 17.09.git.39cd40f (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34258
