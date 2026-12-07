From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-workspace: crashed plasmashell gets restarted without wrapper
Date: Mon, 07 Dec 2026 17:45:37 +0000
Message-ID: <80550.c7490866259@nixpkgs.nixlore.dev>
In-Reply-To: <80550@nixpkgs.nixlore.dev>
References: <80550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80550#issuecomment-7490866259
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plasma 5 has been removed. With Plasma 6 (plasma-workspace 6.8.4), plasmashell runs from the systemd user unit plasma-plasmashell.service, which starts the wrapped bin/plasmashell with --no-respawn and Restart=on-failure, so restarts go through the wrapper instead of KCrash respawning the unwrapped binary.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
