From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Warn on deprecated /var/run in shell paths
Date: Sun, 05 May 2019 16:52:56 +0000
Message-ID: <60996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60996
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The /var/run deprecation in nixpkgs removed
/var/run/current-system/sw/<shell> from `environment.shells` and hence
from `/etc/shells` without any warning to users still using
`/var/run/..` paths in `users.defaultUserShell` or in `users.*.shell`.

This PR tries to smooth the migration by throwing an error on such
shells in configs.

It may be better to warn instead of throwing an error, but at the same time you do not want users to be locked out of their machine because ssh thinks that their shell is invalid/not allowed.

The issue was raised by @Mic92 in @peterhoeg 's PR https://github.com/NixOS/nixpkgs/pull/47856#pullrequestreview-161473775 but was lost in the other comments and the migration to another PR.

###### Things done

- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc @bobvanderlinden, @globin, @flokli for working on #51918

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60996
base-commit: 67b263f6ace7c27c3845a9ce2633f17705f41601
