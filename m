From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Make numpy and scipy depend on openblas
Date: Tue, 26 May 2015 00:42:49 +0000
Message-ID: <7996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7996
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This configures numpy and scipy to use the openblas framework for their linear algebra operations, which seems preferable since it reduces the number and complexity of dependencies (a single library for BLAS and LAPACK). In addition openblas seems to be a lighter-weight dependency (in terms of build time, not sure about size) than ATLAS. In addition, on OSX, the numpy setup.py (and presumably scipy) will impurely check for the existence of the `Accelerate` framework, and if found, will pass it as an argument to `clang`, which will fail. It will not do this if there's a `site.cfg` telling it where to find `openblas`. This keeps things pure, and also makes it cross-platform.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7996
base-commit: 7355066bfe3cb6faa22d3d647850f5a0e5e6511a
