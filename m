From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blender fails to build on unstable
Date: Sun, 13 Jan 2019 21:29:22 +0000
Message-ID: <53898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53898
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Blender now fails to build on unstable. Possibly linker error?
```
...
../../lib/libbf_python_ext.a(bgl.c.o):bgl.c:function py_module_dict_add_method.part.0: error: undefined reference to 'PyCFunction_NewEx'
...
```
Hydra: https://hydra.nixos.org/build/87207532
I'll try to look into it tomorrow.

### Steps to reproduce

- Build `blender` on unstable.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.1, NixOS, 19.03pre166308.626233eee6e (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre166308.626233eee6e, nixos-stable-18.03.133389.b551f89e256, nixos-unstable-19.03pre166308.626233eee6e"`
 - channels(noneucat): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53898
