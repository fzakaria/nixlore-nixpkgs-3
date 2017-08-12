From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_attribute_=E2=80=98localtime=E2=80=99_missing_(cron_service?= =?utf-8?q?)?=
Date: Sat, 12 Aug 2017 07:53:36 +0000
Message-ID: <28116.c321964755@nixpkgs.nixlore.dev>
In-Reply-To: <28116@nixpkgs.nixlore.dev>
References: <28116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28116#issuecomment-321964755
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this should be fixed by 85cab748c7.

However, this does not cause cron to restart when the timezone is changed imperatively so it doesn't fully solve the issue. I'll look into what can be done, but I'm not sure systemd supports taking additional actions on timezone change. Wrapping `timedatectl` could work, but it's really ugly IMHO. Not supporting this use case (i.e. "users have to restart cron manually if they change the timezone imperatively, or just use systemd timers instead of cron") is not optimal either, but it's the best solution I can think of. Any opinions are very welcome!
