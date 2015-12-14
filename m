From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gosmore: fix hash again and disable svn externals
Date: Mon, 14 Dec 2015 15:46:34 +0000
Message-ID: <11709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11709
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gosmore breaks its hash upon every commit on its "map-icons" external due to not locking the external revision number in the top-level repository (see #11524). This commit prevents the externals to be checked out at all, thereby ensuring a consistent hash.

Perhaps this looks wrong at first sight, however I compared the build of the project with the external with this one - and surprisingly the results are actually identical (a small difference in the binary but that's due to a non-deterministic build; the sizes of the binaries are the same). So as the external is apparently not even used for building or installing gosmore, it seemed easiest to simply disable them from being checked out at all.

It could be that the external "map-icons" needs some separate steps for installation, but I rather leave that to someone who actually uses the application - with this merge at least the situation is better than what it was before and will prevent future build failures due to hash mismatches.

Tested against master on Fedora (non-nixos), application starts and appears to be functional.

cc @7c6f434c (Michael Raskin)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11709
base-commit: 9688c39709d3113bcc6c34e89a55f7663cc108bf
