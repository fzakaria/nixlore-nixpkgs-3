From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add high-dpi module
Date: Wed, 13 May 2020 18:57:29 +0000
Message-ID: <87730.c628182349@nixpkgs.nixlore.dev>
In-Reply-To: <87730@nixpkgs.nixlore.dev>
References: <87730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87730#issuecomment-628182349
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: Sorry, missed your mention of Plasma... not finding any clear-cut information online, but I think it's worth twiddling with the QT_* variables to see if it gets things working for you.

So it looks like setting `QT_FONT_DPI=196` and `GDK_DPI_SCALE=1` are enough to get most apps working. Emacs still looks at xorg dpi though. I wish I didn't have to specify QT_FONT_DPI though, maybe this is a bug? Also I think this fails in sddm since all of the plasma5 stuff hasn't been run yet.
