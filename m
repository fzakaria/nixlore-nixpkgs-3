From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Allow /niximpure/impure.sh impurity, only for users wanting it
Date: Wed, 26 Dec 2012 21:28:45 +0000
Message-ID: <229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coming from my previous pull request about this (https://github.com/NixOS/nixpkgs/pull/228), niksnut was against it because it introduces a big source of impurity for everyone.

This new approach makes a 'setup.sh' considering /niximpure/impure.sh only if it has been set in the platform, and the impure derivations coming from that stdenv will all have a different hash compared to the canonical setup.sh.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229
base-commit: 1af2ada7d4c61e79356a0f3f8bcced6159a6e751
