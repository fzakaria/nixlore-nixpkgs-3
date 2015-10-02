From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Rewrite `fetchgitLocal`
Date: Fri, 02 Oct 2015 05:09:25 +0000
Message-ID: <10176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10176
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For practical purposes, here are the changes in behavior:
- When fetching from a subdirectory of a repo, do not rebuild because of
  changes elsewhere in the repo
- Fetch (not-ignored) untracked files too

It does this by letting git hash and export the directory in question, which I believes makes for a cleaner implementation than the ad-hoc copying and hashing that was there before.

We have multiple library in our repo (see https://github.com/unisonweb/platform/blob/master/env.nix) and it was very annoying to needless rebuild everything if anything changes.

@pchiusano

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10176
base-commit: 9594fcf5eca4c4d97d0e76ea97982a7fb271c7ff
