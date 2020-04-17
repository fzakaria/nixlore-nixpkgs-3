From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] systemd: Simplify unit script names
Date: Fri, 17 Apr 2020 07:23:07 +0000
Message-ID: <85428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85428
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make journalctl logs readable again!

* Remove the superfluous `unit-script` prefix. Personally I can tell it’s a script by its distinctive `-start` / `-preStart` / etc. suffix.
* Put it back into `/bin/` (https://github.com/NixOS/nixpkgs/commit/adba92b5ef37e2fb873c29a07d7760119c8701b7 😒) because I don’t want to see those hashes in my `journalctl` output (this and some services printing their own timestamps makes the actual log message start on 3/4 of my screen, and I am not exaggerating).

cc @lheckemann

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85428
base-commit: d79c2dd4d4772c26ee95c4980764b56a5e46e4aa
