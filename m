From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Handle -nostdinc++ properly in cc-wrapper.sh
Date: Tue, 16 Aug 2016 03:26:59 +0000
Message-ID: <17769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17769
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into an awkward situation when trying to shift the darwin stdenv to use llvm 3.8 (all part of the broader darwin renovation effort). Basically `libc++abi` passes `-nostdinc++` to its build, because it manually passes in the `libc++` headers by hand in some way that pleases it more. Unfortunately, our `libc++` setup hook still goes and appends its `-isystem` parameter, which then messes up the build due to some nasty interaction between `#include_next` and double-include prevention.

cc @shlevy @abbradar @vcunat as people who might know how best to handle this. I'd post how to reproduce this situation but it's in the stdenv bootstrap and involves two separate nixpkgs trees, so it's not the most pleasant situation to reproduce/test in.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17769
