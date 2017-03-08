From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rxvt_unicode.terminfo broken
Date: Wed, 08 Mar 2017 16:54:54 +0000
Message-ID: <23402.c285098840@nixpkgs.nixlore.dev>
In-Reply-To: <23402@nixpkgs.nixlore.dev>
References: <23402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23402#issuecomment-285098840
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the terminfo definition is installed on the server (server has appropriate `/run/current-system/sw/share/terminfo/r/rxvt-unicode-256color` and appropriate `$TERMINFO_DIRS`)?

If so, that's strange. Try `strace -e open tput setaf 1` and see if it looks in the right places.
