From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom is broken in master
Date: Sat, 19 May 2018 15:56:38 +0000
Message-ID: <40776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40776
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Zoom crashes on startup: 

```
$ zoom-us
sh: /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libc.so.6: version `GLIBC_2.27' not found (required by /nix/store/fycm4swi722vz4l5ckpqrd4nfzj6av79-v4l-utils-1.12.3/lib/libv4l2.so.0)
zoom started.
Could not initialize GLX
Aborted
```

`glxgears` does work.

```
glxinfo  | grep dir.*render
direct rendering: Yes
```

### Steps to reproduce
Install zoom from master.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.18, NixOS, 18.03.git.ee80654 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - channels(coretemp): `"nixos-18.03.132192.ce0d9d638de"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

CC: @srhb (because you touched it last, but it might be that it was already broken before that).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40776
