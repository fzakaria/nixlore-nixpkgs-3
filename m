From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.gst-python: Use correct package set
Date: Mon, 31 Jul 2017 16:37:29 +0000
Message-ID: <27805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27805
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously this was using pkgs.pythonPackages. This was leading to
a build with an incorrect version of python.

It might be worth having the `pythonPackages = self` attribute for
all pythonPackages instead of just specific packages as it is at the
moment.

This fixes packages which depend on the python3 version of gst-python
such as pitivi.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27805
base-commit: b0ea683c920d33c1c5c67b1e42119b31c378e6e5
