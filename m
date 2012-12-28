From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ensure glibc uses bash for system()
Date: Fri, 28 Dec 2012 10:40:22 +0000
Message-ID: <236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known for long impurity of nixpkgs glibc; it calls /bin/sh.

With ludo, we came up with the suggestion that glibc could be patched to refer to a statically-linked bash 'sh', for any /bin/sh reference. That shouldn't introduce any dependency to early bootstrap-tools or so, and fix some portability problems.

Some people write 'make' recipes using bash, too, and maybe this change would fix 'make' recipes as well. An example of such trouble happens with 'attr-2.4.46', which fails to build if /bin/sh is dash.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236
