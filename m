From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup configuration creates borg-repo before filesystems are mounted
Date: Mon, 07 Dec 2026 15:06:35 +0000
Message-ID: <54747.c7486257712@nixpkgs.nixlore.dev>
In-Reply-To: <54747@nixpkgs.nixlore.dev>
References: <54747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54747#issuecomment-7486257712
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The activation script that created the repo directory was replaced by systemd-tmpfiles in 8d3cf213db5a; `systemd-tmpfiles-setup.service` runs after `local-fs.target`, so the directory is no longer created before the filesystems are mounted.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
