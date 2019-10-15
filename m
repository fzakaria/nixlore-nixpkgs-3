From: "p-alik" <p-alik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.xserver.synaptics.enable=true causes exception while upgrading to 19.9
Date: Tue, 15 Oct 2019 15:33:25 +0000
Message-ID: <71194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71194
X-GitHub-Login: p-alik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My first attempt to upgrade to 19.9 ended in exception while `nixos-rebuild switch --upgrade`:
https://github.com/NixOS/nixpkgs/blob/fa456e42094ad1f0b11bc07ce9800e3c6cd2bf54/nixos/modules/services/x11/hardware/synaptics.nix#L207
because I used synaptics driver only. Agains exception's message `libinput` was disabled at the rebuild time:
```
# nixos-option services.xserver.libinput.enable       
Value:
false
...
```

The issue could be solved by replacing `synaptics` with `libinput` `services.xserver.libinput.enable=true`


**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.63, NixOS, 19.03.173592.e758436f986 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09.809.5000b1478a1"`
 - channels(palik): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71194
