From: "smondet" <smondet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calf package does not set `LV2_PATH`
Date: Sun, 26 Aug 2018 21:43:43 +0000
Message-ID: <45663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45663
X-GitHub-Login: smondet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Should a package like Calf, add its path to the `LV2_PATH` variable?
(https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/calf/default.nix)


### Steps to reproduce

Run a nix-shell with `-p ardour -p calf`, start `ardour5` → it doesn't find the calf plugins.

Add this before starting Ardour:

```
export LV2_PATH=$LV2_PATH:"$(dirname $(which calfjackhost))/../lib/lv2/"
```

and then it finds them.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.65, NixOS, 18.03.133126.4df3426f5a5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.133126.4df3426f5a5"`
 - channels(smondet): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45663
