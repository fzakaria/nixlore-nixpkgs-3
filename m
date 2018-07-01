From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwarf-fortress: 0.44.10 -> 0.44.11
Date: Sun, 01 Jul 2018 08:17:54 +0000
Message-ID: <42554.c401591881@nixpkgs.nixlore.dev>
In-Reply-To: <42554@nixpkgs.nixlore.dev>
References: <42554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42554#issuecomment-401591881
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gone hunting for a root cause, this looks like it:

https://github.com/svenstaro/dwarf_fortress_unfuck/commit/c25627ae92eee04b694a54fd57cf976d8fdd807c#diff-af3b638bc2a3e6c650974192a53c7291R4

libgraphics in unfuck is now built in release mode, which is removing some symbols dfhack needs.

[Edit] reported upstream: https://github.com/svenstaro/dwarf_fortress_unfuck/issues/22
