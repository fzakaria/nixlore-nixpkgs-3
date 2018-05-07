From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nsd: Allow to configure root zone
Date: Mon, 07 May 2018 02:12:15 +0000
Message-ID: <40054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40054
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to run NSD to serve the root zone, one gets the following error message:

`error: illegal name: '.'`

This is because the name of the zone is used as the derivation name for building the zone file. However, Nix doesn't allow derivation names starting with a period.

So whenever the zone is `.` now, the file name generated is `root` instead of `.`.

I also added an assertion that makes sure the user sets `services.nsd.rootServer`, otherwise NSD will fail at runtime because it prevents serving the root zone without an explicit compile-time option.

Tested this by adding a root zone to the `nsd` NixOS VM test.

Cc: @qknight

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40054
base-commit: 2b499afa63f01473a19c7166c1f3750fa45a1bab
