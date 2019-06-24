From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paraview fetch fails: git-lfs
Date: Mon, 24 Jun 2019 18:12:29 +0000
Message-ID: <63740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63740
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to build paraview fails on fetch during submodule vtk-m of submodule VTK, which for some reason tries to run git-lfs. (Maybe something to do with https://gitlab.kitware.com/vtk/vtk-m/blob/master/.gitattributes ?)  Since this happens during fetch, just adding a dep on git-lfs is insufficient.

### Steps to reproduce

```
nix-build -A paraview
...
Submodule 'VTK-m' (https://gitlab.kitware.com/vtk/vtk-m.git) registered for path 'ThirdParty/vtkm/vtk-m'
Initialized empty Git repository in /mnt/home/sw/nix/store/0ai3rsy2158q2jp6sp0c8l7z6xz1jbj4-source/VTK/ThirdParty/vtkm/vtk-m/.git/
remote: Enumerating objects: 52877, done.
remote: Counting objects: 100% (52877/52877), done.
remote: Compressing objects: 100% (15294/15294), done.
remote: Total 52877 (delta 41556), reused 45937 (delta 37500)
Receiving objects: 100% (52877/52877), 16.86 MiB | 15.16 MiB/s, done.
Resolving deltas: 100% (41556/41556), done.
From https://gitlab.kitware.com/vtk/vtk-m
 * [new branch]      hooks      -> origin/hooks
 * [new branch]      master     -> origin/master
 * [new tag]         v1.0.0     -> v1.0.0
 * [new tag]         v1.1.0     -> v1.1.0
 * [new tag]         v1.2.0     -> v1.2.0
 * [new tag]         v1.3.0     -> v1.3.0
git-lfs filter-process: git-lfs: command not found
fatal: the remote end hung up unexpectedly
Unable to checkout a891e6d90a9f07a08ef4187a659c1f25c353668d from https://gitlab.kitware.com/vtk/vtk-m.git.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63740
