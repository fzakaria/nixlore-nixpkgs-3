From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes default pager environment
Date: Wed, 26 Aug 2020 07:09:44 +0000
Message-ID: <13470.c680702220@nixpkgs.nixlore.dev>
In-Reply-To: <13470@nixpkgs.nixlore.dev>
References: <13470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13470#issuecomment-680702220
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

`dmesg -H` (or `dmesg --human`) spawns `less` by default, or the executable pointed to by the `PAGER` env var.  It **won't work** with the current value of `less -R`, because no executable can be found with that exact name.  See [1] for the actual logic.

So, +1 to this PR, which fixes the issue.


1: https://github.com/karelzak/util-linux/blob/master/lib/pager.c#L210
