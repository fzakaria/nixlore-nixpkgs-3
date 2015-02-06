From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add release-notes for unstable revision
Date: Fri, 06 Feb 2015 00:11:44 +0000
Message-ID: <6187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6187
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a followup of a discussion with @wmertens [1] . The idea is to have an "unstable" release notes, which would be copied into new file, cleaned up and started over on each release. Meanwhile one would have where to add notes, so we won't need to write everything from scratch right before a release. I haven't looked into documentation before that; it's possible we've had something like this before somewhere and I've just missed it.

I've also added some first notes to it regarding renames (and new semantics) of some packages. I have a question regarding them -- should I leave old names for compatibility at all, and how should I mark them as "deprecated" if so? For NixOS we have `rename.nix`, but there's no mechanism like this in plain `nixpkgs` AFAIK. For now I've included here a patch to remove old aliases at all -- as one course of action.

A written policy regarding this would be very nice indeed.

1: https://github.com/abbradar/nixpkgs/commit/627f8178b8b779b639a64716dbe13c7a64ad56f0#commitcomment-9611181

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6187
base-commit: 37a39e9cb4217e2abb945d612791adfe92195d7d
