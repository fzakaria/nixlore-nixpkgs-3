From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.vtk: can't be used to satisfy a dep on vtk due to missing packaging metadata
Date: Thu, 09 Apr 2020 04:48:22 +0000
Message-ID: <84774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84774
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.vtk` works in the sense that `import vtk` succeeds, but any Python package which lists `vtk` as a dependency (currently there are none in Nixpkgs) fails to install with `ERROR: Could not find a version that satisfies the requirement vtk`, probably since `lib/python3.7/site-packages` directory contains no `vtk-7.1.1.dist-info` or similar.

Also see #75125 - `z3` has a similar issue and is packaged in a similar way via `toPythonModule`.

@knedlsepp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84774
