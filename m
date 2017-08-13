From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Discussion] Compiler Testing
Date: Sun, 13 Aug 2017 21:06:53 +0000
Message-ID: <28247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28247
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(splitting this from a comment I was about to make on #28223, see that for context-- 'stdenv' here refers to the clang stdenv, as in `llvmPackages_4.stdenv`)

Testing whether this stdenv  works on even basic code requires going a bit "out of the way" to produce an ad-hoc expression like I gave earlier-- on top of remembering to explicitly check this.

It seems like it would be useful to add this to some testing, perhaps ensuring simple C (and C++) apps build on various compiler configurations? (gcc5, gcc6, clang, clang+libcxx)...?

Nix is well-suited to expressing these things (and I'd be happy to work on it),
but first I'd like to gauge interest and thoughts on where this should be implemented
to best integrate with existing development and testing workflows.

Thoughts on the idea on where this should live code-wise to best work with our testing/release workflows?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28247
