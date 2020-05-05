From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix the error of making symlink in setupCompilerEnvironmentPhase.
Date: Tue, 05 May 2020 16:46:47 +0000
Message-ID: <84985.r405946347@nixpkgs.nixlore.dev>
In-Reply-To: <84985@nixpkgs.nixlore.dev>
References: <84985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84985#pullrequestreview-405946347
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Having read through this, I think I get the problem: Before https://github.com/NixOS/nixpkgs/pull/78738, only a subset of the dynamic libraries would be linked to `$out/lib/links`, and only those could have filename collisions, therefore overriding each other. Now with the changes from that PR, all dynamic libraries are put into that directory, therefore all of their filenames can now override each other.

In @junjihashimoto's case, two different packages were providing the same library name (both of them have `libiomp5.so`), and previously not both of these were symlinked to `$out/lib/links`, but now they are, and it seems that the incorrect one got priority.

The current state of this PR only adds a warning when such a conflict occurs. I think a proper fix for this would be to only link libraries to `$out/lib/links` that have non-colliding names, while leaving the others in the `dynamic-library-dirs` of each individual package. But for now, just having the warning from this PR is better than nothing.

Reverting https://github.com/NixOS/nixpkgs/pull/78738 is certainly not the right thing to do though, because without it, the whole macOS workaround thing won't work for probably at least GHC 8.8.\*, possibly breaking all Darwin binaries that need a bunch of dynamic libraries. When I made that PR, GHC 8.6.5 was still the default, so nobody would've really noticed 8.8.\* stuff breaking, but since then 8.8.* has become the default.
