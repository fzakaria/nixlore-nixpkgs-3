From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.1 -> 6.1-20181027
Date: Sat, 10 Nov 2018 11:03:43 +0000
Message-ID: <49859.c437575990@nixpkgs.nixlore.dev>
In-Reply-To: <49859@nixpkgs.nixlore.dev>
References: <49859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49859#issuecomment-437575990
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [changelog](https://invisible-island.net/ncurses/NEWS.html) between 20180127 (release 6.1) and 20181027 is quite big. I'm not sure I would rely on the latest dev snapshot for such a system lib.
Especially keeping in mind that CVE-fixes often needs to be backported to nixpkgs-stable and nixos-release.

Instead it would be safer to `fetchpatch` just the fix for CVE-2018-10754 which is:
https://invisible-mirror.net/archives/ncurses/6.1/ncurses-6.1-20180414.patch.gz
and apply it on top of 6.1 along with the other patch.

:+1:  for the manpage flag
