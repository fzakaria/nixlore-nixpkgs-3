From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] darwin: matplotlib: add needed inputs and set framework flag for darwin
Date: Thu, 22 Oct 2015 16:05:49 +0000
Message-ID: <10542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10542
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should fix pythonPackages.matplotlib on darwin.

Not completely sure, why I need to add "-I${libcxx}/include/c++/v1" to make those headers available on darwin.

Patch is required to skip matplotlib's dummy check for system python, which is not available in darwin sandbox. (matplotlib would build without it, but raise RuntimeErrors later.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10542
base-commit: a9254356d163af27ede1b5ee3b05bb5eb093776f
