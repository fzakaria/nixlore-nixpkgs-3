From: "fendor" <fendor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: can not start CS:GO
Date: Sun, 18 Nov 2018 16:03:15 +0000
Message-ID: <50604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50604
X-GitHub-Login: fendor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am trying to run CS:GO on NixOs installed via Steam. Starting from the graphical UI, no feedback is given, it just doesnt start. The same issue happens with the games Mount&Blade Warband, Rogue Legacy  and Tabletop Simulator. However, the programs Stellaris, Cruser Kings 2 and CIV 5 do work fine. 
I tried to run the steam executables via the terminal:

```bash
⋊> ~/.l/s/S/s/c/Counter-Strike Global Offensive> ./csgo.sh
/home/user/.local/share/Steam/steamapps/common/Counter-Strike Global Offensive/csgo_linux64: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```

```bash
⋊> ~/.l/s/S/s/c/Counter-Strike Global Offensive> ./csgo_linux64
./csgo_linux64: error while loading shared libraries: libtcmalloc_minimal.so.0: cannot open shared object file: No such file or directory
```

I heard, I should use `steam-run`, then the following happened:
```bash
⋊> ~/.l/s/S/s/c/Counter-Strike Global Offensive> steam-run ./csgo.sh
/home/user/.local/share/Steam/steamapps/common/Counter-Strike Global Offensive/csgo_linux64: relocation error: /usr/lib/libc.so.6: symbol _dl_exception_create, version GLIBC_PRIVATE not defined in file ld-linux-x86-64.so.2 with link time reference
``` 

For the executable `csgo_linux64`, `steam-run` changes nothing.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.2, NixOS, 18.09.1363.b37872d4268 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2pre6526_9f99d624`
 - channels(root): `"nixos-18.09.1363.b37872d4268, rootUnstable-19.03pre159472.80738ed9dc0"`
 - channels(baldr): `"stable-18.09.1363.b37872d4268, unstable-19.03pre159472.80738ed9dc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50604
