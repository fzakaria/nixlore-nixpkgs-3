From: "TrevtheForthDev" <TrevtheForthDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't use Racket's OpenGL FFI
Date: Thu, 27 Dec 2018 21:40:13 +0000
Message-ID: <52990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52990
X-GitHub-Login: TrevtheForthDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using ```(require sgl sgl/gl-vectors)```
Racket throws the error:
```ffi-lib: couldn't open "libGLU.so.1" (libGLU.so.1: cannot open shared object file: No such file or directory)```. Sadly, installing libGLU(thus, libGLU.so.1) doesn't fix the error. 
### Steps to reproduce
`nix-env -iA nixos.racket`
store ```#lang racket
(require sgl sgl/gl-vectors)
(gl-begin 'triangles)
(gl-vertex 1 2 3)
(gl-vertex-v (gl-float-vector 1 2 3 4))
(gl-end)``` into a file
`racket filename.rkt`


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.12, NixOS, 18.09.1806.928ff62213b (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(trev): `""`
 - channels(root): `"nixos-18.09.1806.928ff62213b, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52990
