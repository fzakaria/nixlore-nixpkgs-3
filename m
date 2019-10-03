From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "perl-modules: do not create perllocal.pod, for determinism"
Date: Thu, 03 Oct 2019 10:30:29 +0000
Message-ID: <70317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70317
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d0bad145f5e78f2be6d745da305067398722df17.

I don’t think we need this any more, because the generated timestamps are
always set to 1970-01-01.

Reverting this will mean we get man pages for perl programs for free,
because those are generally part of the `install' target.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70317
base-commit: b9c5f849a479345f3659f89d0009c056639692b3
