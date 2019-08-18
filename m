From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Sun, 18 Aug 2019 08:20:56 +0000
Message-ID: <66762.c522301601@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522301601
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I see this correctly, this PR would add an additional 56M (another copy of python3) to the closure size of almost every system.  Even after store optimization this is still an extra 30M (all *.pyc and *.so files contain the store path).  This seems to go completely against the intent of the PR.  In the best case the closure size would only be reduced by a meager 14M.

Wouldn't it make more sense to unbundle the ncurses or sqlite modules like we did with tkinter?
