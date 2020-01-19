From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] gcc: remove versions 4.9 and 5
Date: Sun, 19 Jan 2020 19:36:17 +0000
Message-ID: <77985.c576038633@nixpkgs.nixlore.dev>
In-Reply-To: <77985@nixpkgs.nixlore.dev>
References: <77985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77985#issuecomment-576038633
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some OEM kernels, even recent ones, require GCC 4.9 to build and run appropriately on mobile devices.

Pre-emptively, the same applies for GCC 6 (but not GCC 5 as of now).

I think it would be fine to adopt them in the Mobile NixOS overlay, but at the same time, the Mobile NixOS overlay aims to upstream all requirements back into Nixpkgs.

With that said, is there anything non-obvious y'all can see that would be problematic in adopting the compilers in an overaly? Sure, I would lose the binary cache for them, but that's already a non-issue because I generally build the cross-compiler variants already.

* * *

EDIT: Reading this PR description would have helped: glibc! It looks like gcc49 would need an older glibc, or some other fixup work.
