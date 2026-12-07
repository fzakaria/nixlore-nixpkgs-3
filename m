From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-journal-gatewayd.socket exists but is invalid when services.journald.enableHttpGateway = false
Date: Mon, 07 Dec 2026 22:20:22 +0000
Message-ID: <62766.c7497952726@nixpkgs.nixlore.dev>
In-Reply-To: <62766@nixpkgs.nixlore.dev>
References: <62766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62766#issuecomment-7497952726
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gateway moved to its own module in PR #189277 ("nixos/journald-gateway: init"), entirely under `mkIf cfg.enable`, so no empty unit is created when it is disabled.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
