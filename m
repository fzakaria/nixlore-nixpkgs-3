From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add and update some Perl packages.
Date: Mon, 22 Jun 2015 22:14:06 +0000
Message-ID: <8465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8465
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a fairly substantial update of the Perl packages. The background for this pull request is that I noticed when updating the core `DateTime` packages that a few dependent packages would not build successfully. I could not trace the failed builds to `DateTime` but rather them being out-of-date to the point where the source tarball no longer is available.

I started updating these packages but soon ran into problems where other packages would not build for various reasons or where the new versions had dependencies that were not already in the repo.

Eventually I ended up with this. I have with these changes been able to do a successful `nox-review wip` locally (the build it too large for Travis CI). I believe some 290 packages are rebuilt as a result of these changes but almost all of them are Perl modules and very quick to build (I have done it multiple times on my laptop).

I have added myself as maintainer for all packages I have touched.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8465
base-commit: f12065cba6f190289084e973b4a150c05df1bacb
