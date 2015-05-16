From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libncurses.so.5 link disappeared from ncurses derivation after "staging" merge
Date: Sat, 16 May 2015 13:23:12 +0000
Message-ID: <7810.c102626767@nixpkgs.nixlore.dev>
In-Reply-To: <7810@nixpkgs.nixlore.dev>
References: <7810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7810#issuecomment-102626767
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington, @ttuegel it appears this breakage was caused by your `ncurses` re-factoring. Prior to the `staging` merge, `ncurses` provided `libncurses.so.5`, but that path now appears to be gone, hence the broken `ghc` build.
