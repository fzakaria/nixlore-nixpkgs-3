From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL cannot be reloaded in place for routine configuration changes
Date: Tue, 07 Jul 2015 10:37:56 +0000
Message-ID: <5915.c119164528@nixpkgs.nixlore.dev>
In-Reply-To: <5915@nixpkgs.nixlore.dev>
References: <5915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5915#issuecomment-119164528
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to note, what is the current way to overcome this issue.
1. We `include` or `include_dir` additional file/files to config outside from `/nix/store`, where we can specify dynamic options (didn't test yet if we can specify `hba_file` option twice. EDIT: tested, it works but generates a warning in logs)
2. Send `kill HUP` (but why not `systemctl reload postgresql`? EDIT: `systemctl kill -s HUP postgresql`)
3. Select reloadable options by parsing default `postgresql.conf` file (non-reloadable options have "changes require restart" in comment)
