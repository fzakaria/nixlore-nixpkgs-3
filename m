From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "Cannot compare values of different types" for environment.etc.subgid
Date: Fri, 29 Aug 2014 01:24:42 +0000
Message-ID: <3844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3844
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused by #3100, specifically https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/users-groups.nix#L340. If the user has no uid, sortOn will abort. I'm not sure if a user not having a uid is valid, but I can do it easily just by declaring `users.extraUsers = { name = "znc"; }` (which I do in my nixops expression).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3844
