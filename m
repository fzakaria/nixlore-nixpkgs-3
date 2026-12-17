From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-small: add ncdu
Date: Thu, 17 Dec 2026 00:40:35 +0000
Message-ID: <597623.c7790733746@nixpkgs.nixlore.dev>
In-Reply-To: <597623@nixpkgs.nixlore.dev>
References: <597623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597623#issuecomment-7790733746
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217004035.nrcPdIGJiZuIm_W9mPc0owVzl7ZpkoY-ygAodoABLyo@z>

clang is a mass-rebuild, so at least the default clang should be only updated via staging cycles and will always be cached on master/small. it looks like ncdu depends on clang 22 via zig 0.17, which can change on master, but presumably does not rebuild very often? it should only really be rebuilt if someone makes changes to clang on master that are conditional on version, which is really not that common.

> You mean you'd neither include clang itself? Even if that speeds up countless packages builds on systems running on -small?

given that it is only for the small number of users who critically depend on a tool using the non-default clang, yes. it certainly doesn't make sense to pick and choose clang versions that way.

the small channels are meant to update fast. blocking release-small on a big-parallel build is imo a bad idea, given our aarch64-linux big-parallel is chronically underresourced. that could very easily add hours to a channel update on the -small channels, which is antithetical to the point.
