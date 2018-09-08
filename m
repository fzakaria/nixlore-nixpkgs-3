From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt5 qtModule can subtly break because of `src` and `version` being inherited.
Date: Sat, 08 Sep 2018 18:37:09 +0000
Message-ID: <46388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46388
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #46383 for a subtle breakage.

See [#nixos-dev discussion from today](https://logs.nix.samueldr.com/nixos-dev/2018-09-08#1536428220-1536431659;)

There is probably a need to remove the ability to pass `src` and `version` directly to a qtModule using package, since it can accidentally use the `src` top-level attribute. If a `version` top-level attribute was to be added, it would remove the happy little accident breaking the builds.

This issue is intended to find an actual solution for this to remove the possibility of such breakage to happen again.

cc @ttuegel @bkchr @LnL7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46388
