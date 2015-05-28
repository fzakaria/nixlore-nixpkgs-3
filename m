From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] locate: option includeStore
Date: Thu, 28 May 2015 12:00:48 +0000
Message-ID: <8036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8036
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reasoning:

/nix/store contains lots of duplicates and clutters the output of locate.

I could have made a prunepaths option with a list, but then it would only made have sense to include every locate option.
This way the very common problem with /nix/store is solved and extraFlags handles every other usecase.

Debatable: default value

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8036
base-commit: 479a43cf74bc37267dbb7e57931e7e745b2aa061
