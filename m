From: "victoredwardocallaghan" <victoredwardocallaghan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libraries/libbladeRF: Fix documentation build
Date: Thu, 29 Jan 2015 05:23:50 +0000
Message-ID: <6043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6043
X-GitHub-Login: victoredwardocallaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the documentation is built with pandoc using
some custom bash script. We need to fixup the shebang
for that script to correctly run. Other parts of the
documentation is built using help2man and doxygen.

We also make libtecla a dependency for interactive
help support.

There is an upstream bug that makes builds fail when
pandoc is in PATH. Most importantly however, the
man pages should now build and install correctly.

Signed-off-by: Edward O'Callaghan eocallaghan@alterapraxis.com

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6043
base-commit: 78980ea300a09f4bc8f438475017eec0b454932d
