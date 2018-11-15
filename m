From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: numpy built against buggy OpenBLAS in 18.09 - should we follow numpy builds?
Date: Thu, 15 Nov 2018 15:30:12 +0000
Message-ID: <50407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50407
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While using numpy from 18.09 I noticed that `np.dot()` produces randomly-corrupted output under certain conditions ([numpy issue](https://github.com/numpy/numpy/issues/12394)). 

### Reasons

The problem is likely to be caused by OpenBLAS 0.3.1 which is [default in 18.09](https://github.com/NixOS/nixpkgs/blob/24da975834319efce3af4ef21db5be675d469b7f/pkgs/development/libraries/science/math/openblas/default.nix#L81-L82). This version is [known](https://github.com/numpy/numpy/issues/12394#issuecomment-439035003) to be buggy among numpy devs and they have been [building](https://github.com/numpy/numpy/blob/master/doc/release/1.15.4-notes.rst) all numpy 0.15.x releases (including the latest 0.15.4) against OpenBLAS 0.3.0.

In contrast, nixpkgs-unstable already packaged OpenBLAS [0.3.3](https://github.com/NixOS/nixpkgs/blob/acceb53c5b7c25dc8c820ef0c848a33bedb44300/pkgs/development/libraries/science/math/openblas/default.nix#L81-L82) and I guess is already being used for numpy builds.

### Proposal

I suggest that the versions of dependencies used by numpy/scipy derivations (by default) should exactly match the versions used in binary builds done by numpy/scipy communities. The possibility of basic linear algebra routines working incorrectly is simply unacceptable and I think this possibility is minimized if we use the same dependency versions.

@ttuegel @FRidh 

EDIT: ping maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50407
