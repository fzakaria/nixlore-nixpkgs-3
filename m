From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/60] Add service module and test for Taskserver
Date: Tue, 05 Apr 2016 17:20:00 +0000
Message-ID: <14476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14476
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This picks up on #7729 and particularly on #7771, where this branch is based on (plus my earlier work in matthiasbeyer/nixpkgs#3). However, it's without the commits from @jgeerds, because I already had refactored the service module back then (which didn't get pushed to #7771).

The implementation works and the test passes, but there are still a few issues to fix, such as:
- [x] Add a way to specify certificate generation options, especially for >2048 bit keys.
- [x] Less verbose certificate creation, because right now it spams the journal all over the place during the startup.
- [x] Make sure we don't interfere with user-set certificates in the helper tool.
- [x] Check whether CA exists in the helper tool to avoid race conditions.
- [x] Document usage of `nixos-taskserver` in the module documentation.
- [x] Allow to remove and suspend users, groups and organisations.
- [x] Introduce an `extraConfig` option (maybe even call it `config` and make it an `attrsOf`?).
- [x] Improve the systemd service definition (things such as `execReload`, `chroot`, `PrivateTmp`, etc.. maybe even socket activation?).
- [x] Rewrite `nixos-taskserver` in one programming language only.

I'd like to apologize to @matthiasbeyer in particular for not getting back to this earlier.

Cc: @matthiasbeyer, @jgeerds and also @nbp, @lethalman, @jagajaga, @bjornfor, @Lassulus who commented/reviewed #7771

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14476
base-commit: 8f7d11e39c662bf7acd4e8cb05b6d3596bdbf203
