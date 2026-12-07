From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.extraLayouts option does not play well with startx command
Date: Mon, 07 Dec 2026 17:45:32 +0000
Message-ID: <84726.c7490863614@nixpkgs.nixlore.dev>
In-Reply-To: <84726@nixpkgs.nixlore.dev>
References: <84726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84726#issuecomment-7490863614
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since c72c02ab2677 (2020-12), startx uses a system xserverrc that starts X with -config and -xkbdir pointing at the patched xkb directory. Checked with Xvfb from current master: setxkbmap with a custom extraLayouts layout fails with "Error loading new keyboard description" without -xkbdir and no longer errors with it.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
