From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cura: weird non-deterministic corruption of larger meshes
Date: Fri, 19 Apr 2019 18:38:16 +0000
Message-ID: <59901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59901
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When loading larger STL files, cura sometimes corrupts them in seemingly random ways (every time different, very rarely the import works successfully):

![mutilated_benchy1](https://user-images.githubusercontent.com/313929/56435629-72811c00-62d9-11e9-9b5d-4d365083d2ca.png)
![mutilated_benchy2](https://user-images.githubusercontent.com/313929/56435631-74e37600-62d9-11e9-8f00-e7cfe7afc7be.png)

This is not just an OpenGL rendering problem, it also affects the sliced output:

![sliced_benchy1](https://user-images.githubusercontent.com/313929/56435649-8593ec00-62d9-11e9-9a4f-5762e11d8e90.png)

For comparison, this is how it should look like:

https://user-images.githubusercontent.com/313929/56435660-93497180-62d9-11e9-8036-aaf0c207c28b.PNG

 - I cannot reproduce this issue on either ubuntu (with the PPA version of cura) or windows.
 - At first I thought this might be a problem with our OpenBLAS version (e.g. like #50407).  However there are no problems on ubuntu, which uses the same numpy and openblas versions.
 - The larger the STL file, the more likely the problems.  For example I could not succesfully import a larger STL file with 3 million faces at all.  (The same file shows no issues in either ubuntu or windows.)
 - The issue also occurs with 3MF files instead of STL.
 - I can also reproduce the issue with cura 3.6 on the stable channel.

This is the relevant part of the cura log output:
```
2019-04-19 20:31:01,074 - INFO - [Thread-3] STLReader.STLReader.load_file [46]: Using NumPy-STL to load STL data.
/nix/store/wmy9m8lam3ja21khh2yfp3crh4lb6pml-python3.7-uranium-4.0.0/lib/python3.7/site-packages/UM/Mesh/MeshData.py:436: RuntimeWarning: invalid value encountered in true_divide
  n[:, 0] /= l
/nix/store/wmy9m8lam3ja21khh2yfp3crh4lb6pml-python3.7-uranium-4.0.0/lib/python3.7/site-packages/UM/Mesh/MeshData.py:437: RuntimeWarning: invalid value encountered in true_divide
  n[:, 1] /= l
/nix/store/wmy9m8lam3ja21khh2yfp3crh4lb6pml-python3.7-uranium-4.0.0/lib/python3.7/site-packages/UM/Mesh/MeshData.py:438: RuntimeWarning: invalid value encountered in true_divide
  n[:, 2] /= l
2019-04-19 20:31:01,505 - DEBUG - [Thread-3] UM.Mesh.MeshData.calculateNormalsFromVertices [444]: Calculating normals took 0.03203701972961426 seconds
2019-04-19 20:31:01,519 - DEBUG - [Thread-3] STLReader.STLReader._read [97]: Loaded a mesh with 677118 vertices
2019-04-19 20:31:02,156 - DEBUG - [Thread-3] UM.Mesh.MeshData.approximateConvexHull [401]: approximateConvexHull(target_count=1024) Calculating 3D convex hull took 0.635796308517456 seconds. 21245 input vertices. 21245 output vertices.
/nix/store/rxvw3i2kmnjc3yc41xg4xfc0k2sygr2c-python3.7-numpy-1.16.1/lib/python3.7/site-packages/numpy/linalg/linalg.py:2480: RuntimeWarning: overflow encountered in multiply
  s = (x.conj() * x).real
/nix/store/wmy9m8lam3ja21khh2yfp3crh4lb6pml-python3.7-uranium-4.0.0/lib/python3.7/site-packages/UM/Mesh/MeshData.py:333: RuntimeWarning: invalid value encountered in true_divide
  data[:, 0] /= lengths
/nix/store/wmy9m8lam3ja21khh2yfp3crh4lb6pml-python3.7-uranium-4.0.0/lib/python3.7/site-packages/UM/Mesh/MeshData.py:334: RuntimeWarning: invalid value encountered in true_divide
  data[:, 1] /= lengths
/nix/store/wmy9m8lam3ja21khh2yfp3crh4lb6pml-python3.7-uranium-4.0.0/lib/python3.7/site-packages/UM/Mesh/MeshData.py:335: RuntimeWarning: invalid value encountered in true_divide
  data[:, 2] /= lengths
2019-04-19 20:31:02,280 - DEBUG - [Thread-3] UM.FileHandler.ReadFileJob.run [69]: Loading file took 1.2 seconds
```
Compared to ubuntu, the only differences are the `RuntimeWarning` and `Thread-3` (on ubuntu it's `Thread-1`).  The number of imported faces is also the same.

cc @abbradar @orivej

### Steps to reproduce

1. Download a [benchy](https://www.thingiverse.com/download:1223854).
2. `nix-shell -p cura --run cura`
3. File/Open
4. Look at the corrupted model (you might need to repeat, sometimes it works)

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.19, NixOS, 19.09pre174426.acbdaa569f4 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(gebner): `""`
 - channels(root): `"nixos-19.09pre174426.acbdaa569f4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59901
