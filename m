From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: improve our downstream patch situation
Date: Thu, 13 Feb 2020 18:11:43 +0000
Message-ID: <80038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80038
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, our release process of a new systemd version is quite complicated.

This is mostly due to the fact that we apply a lot of patches on top of systemd upstream (currently 27!).
We currently track those in a custom https://github.com/nixos/systemd fork of systemd, which is very hard to maintain.

 - A separate repo needs separate commits there, very few people can push branches there, and PRs aren't really right
 - It's hard to keep track with `systemd-stable`, and we don't want to rewrite history on pushed branches either.
 - Legitimately removed patches (https://github.com/NixOS/nixpkgs/pull/67858, ) accidentially got reintroduced (https://github.com/NixOS/nixpkgs/pull/69284)
 - It's way too many patches in general!

Ideally, we'd end up with like 4-5 downstream patches, have upstreamed the others in a more generic fashion, or just handled differently.

I pushed a WIP of that effort to https://github.com/flokli/nixpkgs/commits/systemd-mainline, would be happy to see some helping hands.

cc @andir @edolstra @Mic92 @arianvp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80038
