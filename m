From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkForce on environment.etc.*.source is broken
Date: Sun, 24 Jul 2016 16:32:02 +0000
Message-ID: <17237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17237
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm unable to override a file in /etc by using mkForce. In particular, I want to override /etc/pulse/client.conf, which the pulseaudio module intentionally generates even when disabled. The error looks like this
```
$ nixos-rebuild switch
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/19rmp978pxk5v12p4g5dpaymxw47zkhx-etc.drv
  /nix/store/rsjhxx88ag67c5djni3zdyknwqljc31k-nixos-system-gurney-16.09.git.e12b425.drv
building path(s) ‘/nix/store/h1vamvsg8857m8lzqcgi1hbih2maji20-etc’
duplicate entry pulse/client.conf -> /nix/store/18ndhf1s92yz3f6fky348whkzna07kj5-client.conf
mismatched duplicate entry /nix/store/wg7g3wc9d2abz2dyh1i8z0m3937ynln4-client.conf <-> /nix/store/18ndhf1s92yz3f6fky348whkzna07kj5-client.conf
builder for ‘/nix/store/19rmp978pxk5v12p4g5dpaymxw47zkhx-etc.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/rsjhxx88ag67c5djni3zdyknwqljc31k-nixos-system-gurney-16.09.git.e12b425.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/rsjhxx88ag67c5djni3zdyknwqljc31k-nixos-system-gurney-16.09.git.e12b425.drv’ failed
```
This was previously reported as https://github.com/NixOS/nixpkgs/issues/6161.
### Steps to reproduce

I have this in my configuration.nix
```
  environment.etc = [
    { target = "pulse/client.conf";
      source = pkgs.lib.mkForce clientConf;
    }
  ];
```
where `clientConf` is the result of some call to `pkgs.writeText` - contents shouldn't matter.
## Technical details

running nixos, nixpkgs commit d45802973fa3281fdf10c6dafa9b6889b64b5b2f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17237
