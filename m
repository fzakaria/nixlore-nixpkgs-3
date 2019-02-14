From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow using LLVM for cross compilation toolchain
Date: Thu, 14 Feb 2019 20:49:12 +0000
Message-ID: <55750.c463789884@nixpkgs.nixlore.dev>
In-Reply-To: <55750@nixpkgs.nixlore.dev>
References: <55750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55750#issuecomment-463789884
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding crtbegin/crtend bits: https://reviews.llvm.org/D28791 .

We may want to start looking at using LLVM utilities for binutils, there's a build-time option and they act like the gnu binutils if symlink'd over I think.  No idea how well they'd be suited to our needs but something to keep in mind.  And of course optionally using LLD as default linker :).

Looking at these changes presently! :)
