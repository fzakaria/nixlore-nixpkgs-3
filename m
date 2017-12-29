From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting nginx hangs forever
Date: Fri, 29 Dec 2017 16:38:34 +0000
Message-ID: <33172.c354468825@nixpkgs.nixlore.dev>
In-Reply-To: <33172@nixpkgs.nixlore.dev>
References: <33172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33172#issuecomment-354468825
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [commit message of the commit that introduced this logic in systemd](https://github.com/systemd/systemd/commit/e266c068b5597e18b2299f9c9d3ee6cf04198c41) also gives some hints:

The problem might be that if a `systemctl daemon-reload` makes systemd discover a new nginx unit file (put there by `switch-configuration`), and that one has an `ExecStart` line with different contents, then that warning case gets triggered.

The commit message says

> However, in most cases (we assume that in most common case unit file command list is not changed while some other command is running for the same unit) it should cause that systemd does the right thing, which is restoring execution exactly at the point we were before daemon-reload.

I'm not sure if this is problematic or not: we certainly "change the unit file command list" while a command (nginx) is running, but we have only one `ExecStart=` command, so "while some _other_ command is running" is not true for us.
