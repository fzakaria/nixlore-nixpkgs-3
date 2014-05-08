From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd stuck at tty-ask-password-agent
Date: Thu, 08 May 2014 23:00:16 +0000
Message-ID: <2584.c42616675@nixpkgs.nixlore.dev>
In-Reply-To: <2584@nixpkgs.nixlore.dev>
References: <2584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2584#issuecomment-42616675
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The presence of `systemd-tty-ask-password-agent` means nothing - systemctl always starts it to handle any password queries that might come up. There probably is some systemd service that hangs or is waiting for some device dependency to appear. To see which, run `systemctl list-jobs`.
