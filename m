From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prune unused/unneeded/old versions of llvm
Date: Thu, 06 Apr 2023 12:40:23 +0000
Message-ID: <44372.c1499005111@nixpkgs.nixlore.dev>
In-Reply-To: <44372@nixpkgs.nixlore.dev>
References: <44372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44372#issuecomment-1499005111
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _LLVM7_

Given that this was the default nixpkgs LLVM version not that long ago, I'm not sure if it is prudent to remove it already. In general it seems to me that a push to remove old stuff just for the sake of it is just annoying busywork that usually only has the tangible result of annoying downstream users.

I do not think that removing old versions of LLVM helps us with refactoring the LLVM expressions. Only unifying all LLVM >= 8 expressions is already an incredibly big task. I'd rather recommend having a common expression going forward, i.e. git, 15, 16, … that we continuously update to also support whatever new version comes out.

That being said, GHC 8.8.4 is not strictly needed anymore from a nixpkgs perspective, i.e. it is neither used for bootstrapping nor required by any specific package, but there is also no particular reason to remove it either.
