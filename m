From: "ghasshee" <ghasshee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sagemath8.6 inotebook cannot load jmol
Date: Wed, 05 Jun 2019 16:24:00 +0000
Message-ID: <62736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62736
X-GitHub-Login: ghasshee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

in sage interpreter, it can call jmol correctly. 
But in inotebook mode, it does not. 

### Steps to reproduce

open browser inotebook with : 
```
sage -inotebook
``` 

Then create new sheet and 
copy paste and run : 
```
x,y,z = var('x,y,z')
f = x^3-x*z^2+y^2*z
g = x^2+y^2+z^2-1
implicit_plot3d(g*f,(x,-1,1),(y,-1,1),(z,-1,1))
``` 


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.5, NixOS, 19.03.172765.55df3fe5f3f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(ghasshee): `"nixos-19.03.172765.55df3fe5f3f, nixpkgs-19.03pre161900.61c3169a0e1"`
 - channels(root): `"nixos-19.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62736
