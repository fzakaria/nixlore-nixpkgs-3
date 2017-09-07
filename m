From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Statically link executables for haskell packages by default
Date: Thu, 07 Sep 2017 12:00:52 +0000
Message-ID: <29011.c327778652@nixpkgs.nixlore.dev>
In-Reply-To: <29011@nixpkgs.nixlore.dev>
References: <29011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29011#issuecomment-327778652
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Downloading 300 files is an overhead.

That depends ... if you're installing not just one Haskell executable but several, then a significant part of those 300 store paths might get re-used. Also, Haskell library store paths tend to be small, so downloading 300 of them is no big deal, actually. Last but not least, I'm not entirely sure that the  number "300" is actually an accurate guess. :-)

> With static linking you can optimize dead code elimination pretty far, going above the bar of dynamic linking that has to include all symbols.

Yes, that is true. The optimizer can do more in statically linked builds. Also, there is the issue of startup-times, i.e. statically linked Haskell binaries like git-annex etc. tend to start much faster than dynamically linked ones.
