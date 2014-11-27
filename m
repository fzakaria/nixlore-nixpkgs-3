From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ccl: 1.8 -> 1.10
Date: Thu, 27 Nov 2014 05:36:04 +0000
Message-ID: <5148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5148
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bump ClozureCL version

I modernized the package definition to no longer use builderDefsPackage. The package now gets the latest release from the SVN repo because the tarball doesn't contain [a patch](http://trac.clozure.com/ccl/changeset/16129) to make it runs with recent Linux kernels (>3.15). It also explicitly rebuilds the Lisp kernel, which seems like the Right Thing To Do(tm).

(It probably could be ported to Darwin as well, but I don't have any machine to test this with. Also, we likely don't need to package _everything_ into "$out/share/ccl-installation", but I have no idea what files we really want and/or need, and the Gentoo build also gives up on this and ships everything, so I did too. :) )

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5148
base-commit: dae0611770645a17cc991d302a0bab2d4302bb02
