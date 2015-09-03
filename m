From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use bundled LLVM with Julia
Date: Thu, 03 Sep 2015 22:29:51 +0000
Message-ID: <9648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9648
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Julia 0.3 expects patched LLVM; without it we can get segfaults (see https://github.com/JuliaLang/julia/issues/12927). Notice that 0.2 doesn't apply any important patches to LLVM and 0.4-dev uses 3.6 (without any non-upstream patches, too), so this is a 0.3-specific thing.

cc @ttuegel @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9648
base-commit: c31a677482bf010d46bdd61cd447fe403b167949
