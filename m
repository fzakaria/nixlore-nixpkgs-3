From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/users-groups: chown home on createHome
Date: Tue, 07 Mar 2017 23:46:14 +0000
Message-ID: <23623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23623
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes #23619. This should work as documented and has valid use cases.

We should fix this in both 16.09 and 17.03.

###### Discussion

Should we also `chmod(700)` if the directory exists? In the docs it specifically says only the owner and group of the directory are modified but this could also be useful. Or should we expose an option to specify the mode?

It's a bit unfortunate that the semantics of `createHome` doesn't really match its name. I think `manageHome` would be more fitting but not sure if the breakage is worth it. This should obviously not make it into 17.03.

cc @arianvp @globin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23623
base-commit: e206d5ab63b64b377c22488ac0b33481bef9bf21
