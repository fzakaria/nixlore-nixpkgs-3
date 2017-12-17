From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sway unset LD_LIBRARY_PATH if this var is not exposed at build-time
Date: Sun, 17 Dec 2017 12:40:59 +0000
Message-ID: <32755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32755
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/swaywm/sway/blob/master/CMakeLists.txt#L58:L60
https://github.com/swaywm/sway/blob/master/sway/main.c#L328:L332

Because of this i.e. `alacritty` does not work under `sway`.

### Steps to reproduce
```sh
~ printenv LD_LIBRARY_PATH # before sway
/run/opengl-driver/lib
~ sway
~ if [ -z ${LD_LIBRARY_PATH} ]; then echo "var is unset"; fi # under sway
var is unset
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.11.0, NixOS, 18.03pre122666.afe9649210c (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre122666.afe9649210c"`
 - channels(ne-sted): `"nixos-18.03pre122691.ea15e436939"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32755
