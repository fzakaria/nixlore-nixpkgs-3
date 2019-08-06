From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] tortoisehg: untie from mercurial and update to 5.0.2
Date: Tue, 06 Aug 2019 08:22:11 +0000
Message-ID: <66173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66173
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I've added `tortoisehg` package, it turned out that mercurial updates
sometimes broke thg. I've added a comment to `mercurial/default.nix` to
update torotisehg version during mercurial updates, but this worked the other way round:
mercurial stopped to be updated regularly (https://github.com/NixOS/nixpkgs/pull/60993).

And sadly it didn't solve the issue - https://github.com/NixOS/nixpkgs/issues/61759.

Here I'm trying to untie them. Tortoisehg will build a custom mercurial package
if versions don't match. This makes updating tortoisehg more complicated,
but it is still better than current situation.

Fixes https://github.com/NixOS/nixpkgs/pull/66164
Unbreaks https://github.com/NixOS/nixpkgs/pull/60993 (which is probably outdated now)
Needs backport to 19.03 for https://github.com/NixOS/nixpkgs/issues/61759

cc @ryantm: I think bot updates will work for mercurial, but will break for `tortoisehg`. What can I do to fix that?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66173
base-commit: 2ca09a94be5182c8f8cc688eaded558d827312f1
