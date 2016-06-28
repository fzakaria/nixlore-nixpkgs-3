From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stack overflow caused by `nixpkgs/.git/` directory
Date: Tue, 28 Jun 2016 09:04:51 +0000
Message-ID: <16570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16570
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

My nixpkgs is in the `~/nixpkgs/` local git directory. When I execute "nixos-rebuild build", I get a

> "error: stack overflow (possible infinite recursion)"

If I delete the `~/nixpkgs/.git/` directory (i.e., only the `.git/` internal subdirectory), "nixos-rebuild build" works fine. I worked around the problem by cloning again from github.
## Technical details
- System: `channels/nixos-unstable`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16570
