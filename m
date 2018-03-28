From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/version: fix nixops pre 1.6 compatibility
Date: Wed, 28 Mar 2018 00:41:13 +0000
Message-ID: <37955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37955
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should be able to deploy a NixOS 18.03 system with the current nixops stable release. Some options were renamed, so instead of `mkRenamedOptionModule` we introduce them as read-only interal options that won't be rendered in the manual.

Only the options that are needed to make nixops evaluations succeed were added.

This commit should probably be reverted after or before the 18.09 release, depending on the nixops 1.6 release.

The user will not get the warning that these have been renamed but this change is mentioned in the release notes.

Fixes #34253.

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37955
base-commit: 15c744a06d606ac5f9f53498756765a4764ce6ca
