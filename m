From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ld-wrapper: Fix adding directories to rpath
Date: Mon, 07 Aug 2017 15:18:21 +0000
Message-ID: <28012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28012
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a bug introduced in #27831: `for path in "$dir"/lib*.so` assumed that all libs match `lib*.so`, but 07674788d6932fe702117649b4cd16512d2da8a9 started adding libs that match `*.so` and `*.so.*`.

Reported by @globin at https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-320639867

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28012
base-commit: 810fb0c9682053dcaa3eadfff4f52128f9cb5c4f
