From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd user timers will not start
Date: Sat, 25 Feb 2023 19:38:06 +0000
Message-ID: <22807.c1445189291@nixpkgs.nixlore.dev>
In-Reply-To: <22807@nixpkgs.nixlore.dev>
References: <22807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22807#issuecomment-1445189291
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this problem today and there is another detail that the timers you create at the moment are only enabled at the next login. Without relogging the timer will not appear in `systemctl list-timers --user` but if you pass `--all` too it will appear.

It's an easy fix though, just `systemctl start` the timer. Maybe it should be started automatically in activaction time.
