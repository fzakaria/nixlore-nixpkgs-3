From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildenv: support very long `paths`
Date: Wed, 21 Oct 2015 10:02:08 +0000
Message-ID: <10506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10506
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes #9757, given that patch #9757 (comment) is applied. The size limit for passing via environment is selected somewhat arbitrary (it's highly platform-specific and stack size specific as far as I remember).
It causes a mass rebuild for my system; I assume it would for others.

NOTE: I don't know Perl and have been mostly following solutions from the Internet, so this might be ugly; any fixes from Perl practitioners would be very appreciated!

cc @vcunat @edolstra. Copy of #10400, based on `staging` now since this is a mass rebuild.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10506
base-commit: cf787f028246fbf7c66c4d5482b9966d3f5745ff
