From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: w3m: fails to build with mouseSupport
Date: Sat, 05 Sep 2015 19:24:20 +0000
Message-ID: <9652.c137988107@nixpkgs.nixlore.dev>
In-Reply-To: <9652@nixpkgs.nixlore.dev>
References: <9652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9652#issuecomment-137988107
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to build gpm with curses support. E.g. `gpm = gpm.override { inherit ncurses; };`. Maybe we should add a variant of w3m with mouse support.
