From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Sun, 21 May 2017 23:44:00 +0000
Message-ID: <25980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a retry of
https://github.com/NixOS/nixpkgs/pull/23000

A crucial difference is that most of the machinery to assemble
a bundler working environment is now part of basic.nix,
and bundlerEnv uses that and then
binstubs in the specific gem it's being built for.

This is preliminary,
in that I'm thinking that there should also be
a builder expression to build a Gemfile
and then put links to explicit executables into $out.

At the moment though, I think this could be merged
as is:
it replaces all the functionality of bundlerEnv
and lays the groundwork for other things.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25980
base-commit: 4e88906f41f77c8a716dff2e4da1b2b3b0c29fd3
