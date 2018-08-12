From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: linux: inherit texinfo in stage4 instead of the final stdenv
Date: Sun, 12 Aug 2018 10:59:36 +0000
Message-ID: <44932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44932
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a809fdc8e1b0c1d49d40815d9bac0de27ddab5f1 and then
achieves the same result (not rebuilding texinfo three times)
but without dragging bootstrap tools into the closure.

###### Motivation for this change

https://github.com/NixOS/nixpkgs/pull/39457#issuecomment-412314431

###### Things done

- [X] Builds.
- [X] `nix-store -qR` for `stdenv`, `texinfo`, `texinfoInteractive` have no `bootstapTools`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44932
base-commit: 98df4f635136e63644cb0ab646b55d60cbb444a4
