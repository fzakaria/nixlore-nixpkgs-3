From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paraview needs numpy for Python Calculator filter
Date: Thu, 15 Mar 2018 15:50:39 +0000
Message-ID: <37118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37118
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

To use the Python Calculator filter in paraview, numpy is needed. If I try to use it with a freshly installed paraview I get:
```
Traceback (most recent call last):
  File "<string>", line 2, in <module>
  File "/nix/store/d92k2xxkhxqy3r0wz432pg4jv7p90gm6-paraview-5.4.1/lib/paraview-5.4/site-packages/paraview/calculator.py", line 9, in <module>
    raise RuntimeError ("'numpy' module is not found. numpy is needed for "\
RuntimeError: 'numpy' module is not found. numpy is needed for this functionality to work. Please install numpy and try again.
```
I've tried to modify the derivation to include `pythonPackages.numpy` in the `buildInputs`, but it doesn't appear in the dependency list and the error persists:
```
$ nix-store --query --references $(which paraview)
/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131
/nix/store/4zd34747fz0ggzzasy4icgn3lmy89pra-gcc-7.3.0-lib
/nix/store/wrljfs7v9l21gwh0gnnz159a4sc187mm-libICE-1.0.9
/nix/store/jy5wkghf5949bc3cqlr8c4jh4098xn7x-libSM-1.2.2
/nix/store/nhdz0xslz3p73k467lcakn8xspbg5kwv-libX11-1.6.5
/nix/store/01hk16xsvma9mvjyfz522y0yynkfn8fq-qtbase-5.10.1
/nix/store/1zqfiackp7v4pnic60sv9f6rp3ll5zyf-qttools-5.10.1
/nix/store/25j1sxq49nbgk3mkw3fgr1965a0qlwa9-libXext-1.3.3
/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14
/nix/store/7gkfw0hq9jpy92wlqlv67vgddpzj04ga-mesa-17.3.3
/nix/store/93mph3v3kl40dz4bfxp0y4cp0hrlf4n8-qtbase-5.10.1-bin
/nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1
/nix/store/dw3hk31n2k3z4v9fgv0wa9x7jmzfv83y-qtx11extras-5.10.1
/nix/store/gqg2vrcq7krqi9rrl6pphvsg81sb8pjw-gcc-wrapper-7.3.0
/nix/store/mnjhza4y211xkr311a2xygirndrqa7sd-libXt-1.1.5
/nix/store/w68c6s4vmhamcpj5bnm7gs8w6imn9igl-qtbase-5.10.1-dev
/nix/store/790sp9iy9ydci0cb03jkb5v84py1whlj-paraview-5.4.1
```
### Steps to reproduce

Apply a Python Calculator to a dataset and try to access the arrays, e.g. `inputs[0].PointData['foo'] `.

## Technical details
```
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/dzvh4f6ihkwg44mmf2awxg564k1s8khg-nix-info
copying path '/nix/store/dzvh4f6ihkwg44mmf2awxg564k1s8khg-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-116-generic, Ubuntu, 16.04.4 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(frijters): `"nixpkgs-18.03pre130569.7a04c2ca296"`
 - nixpkgs: `/home/frijters/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37118
