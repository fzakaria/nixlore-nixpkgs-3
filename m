From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Move licenseAllowed check into the builder attribute (fixes #7541)
Date: Mon, 17 Aug 2015 20:03:42 +0000
Message-ID: <9305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9305
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As said in the bug, it was too strict before.

Note that this only works with overrideCabal (and possibly autonix's overrideDerivation) because lib.overrideDerivation's meta handling is broken (#7425).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9305
base-commit: 42ea0d3341e00f03743fd80c910bda7d84cb2709
