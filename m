From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texlive: fix fmtutil invocation, generate all formats
Date: Wed, 22 Aug 2018 15:04:39 +0000
Message-ID: <45466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45466
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the latest texlive 2017 update (#40826) fmtutil didn't generate all formats when the `texlive.combined.scheme-xxx` packages were built, so they would have to be generated on-demand at runtime and put in the user's `~/.texlive201?`. This has broken some hydra builds  (e.g. `cddlib` because there is no writable `$HOME` in the sandbox, see discussion in #40826 . 

This fix by @dtzWill  (thanks!) applies both to texlive 2017 (current master) and texlive 2018 (#45432). Putting it in a PR to let ofborg check the number of rebuilds.

---

cc @vcunat @timokau

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45466
base-commit: d944690b7b7a512268467e0bc9d45ca6bcdf9824
