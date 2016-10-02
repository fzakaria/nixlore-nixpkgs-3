From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [16.09] wayland: revert global version back to 1.9 [-> staging]
Date: Sun, 02 Oct 2016 18:20:46 +0000
Message-ID: <19168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19168
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Using an old wayland only for mesa breaks stuff at runtime (kde for example).
It's better to have a consistent wayland for every package including mesa.

I would be _very_ surprised if this breaks stuff that worked before.

CC @vcunat (original change) @ttuegel (kde) @domenkozar (release) 

ref comments https://github.com/NixOS/nixpkgs/commit/7a003eb9d52bc0210308af473e706c065a21aa40
ref #16779 

I filed this against staging because it causes a bigger rebuild and release is very near. Imo it should be merged into staging as soon as possible. Merging into release-16.09 could still be discussed, but we would get a full evaluation sooner.
###### Things done
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19168
base-commit: 3d11b24f1f50fbfeb79d2d88e340aabaf725f01c
