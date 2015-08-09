From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spyder: 2.2.5 -> 2.3.6
Date: Sun, 09 Aug 2015 09:25:33 +0000
Message-ID: <9174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9174
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrades spyder to the latest version.

Currently, spyder on Nix is only available for Python 2 while it can work with Python 3 as well.
Therefore, I added `spyder = callPackage ../applications/science/spyder {};`.

The module `rope` is recommended but not (yet) ported to Python 3. Therefore, I removed it from the list of requirements. It might be nice to optionally add it for Python 2. Also, how to handle the rope option on the top?

It built and worked fine on Python 3. However, on Python 2 installation failed with `error: option --old-and-unmanageable not recognized`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9174
base-commit: 6b866a37fc62321b42a6dd82f058d5c152c1c6e7
