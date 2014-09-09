From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodePackages: add support for recursive dependencies
Date: Tue, 09 Sep 2014 20:57:55 +0000
Message-ID: <4018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4018
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a drop-in replacement that handles nodejs recursive dependencies by
propagating already visited nodejs packages and creating shims for recursive
ones. This implementation handles both, new and old npm2nix output format.

I tried to make it work without changing format(i had to change list of dependencies to attribute set of dependencies), but turns out that i was not able because of stack overflows.

Thanks to @svanderburg for providing his implementation, it would be a lot
harder without it.

Here is pull request for npm2nix format change: https://github.com/NixOS/npm2nix/pull/10

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4018
base-commit: e3fd4499ef296f4769cf4e9e91f1ccfd16325b0f
