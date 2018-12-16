From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ps2client: init at 2018-10-18
Date: Sun, 16 Dec 2018 19:19:37 +0000
Message-ID: <52396.r185399576@nixpkgs.nixlore.dev>
In-Reply-To: <52396@nixpkgs.nixlore.dev>
References: <52396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52396#pullrequestreview-185399576
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have seen that line on the upstream Makefile:

https://github.com/ps2dev/ps2client/blob/92fcaf18aabf74daaed40bd50d428cce326a87c0/Makefile#L6

Certainly it needs a local, Nix specific patch. That Makefile explicitly searches `/usr/` in order to find include standard files, and it needs to be avoided.

I would suggest an inline sed script to get rid of that line - or at least the problematic `-I/usr/include -I/usr/local/include` part.

What do you think?
