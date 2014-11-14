From: "rened" <rened@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] update julia, make it portable accross cpu architectures
Date: Fri, 14 Nov 2014 15:21:07 +0000
Message-ID: <4985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4985
X-GitHub-Login: rened
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove old julia versions except for 0.2.1
- Make 0.3.2 the default
- Build julia with `JULIA_CPU_TARGET=core2`. This gets rid of the impurity that the build output would be different on different build machines, eg. important when copying closures / using nixops. This is the same way the official julia binary releases are built. The actual JIT code generation is unaffected by this and is still optimized to the architecture julia is running on.

@7c6f434c could you please take a look whether you are ok with this?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4985
base-commit: ca441636f1a21a68d053e11a815c16f531deba29
