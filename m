From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: suspend does not trigger, despite desktopManagerHandlesLidAndPower = false
Date: Tue, 18 Aug 2015 00:43:20 +0000
Message-ID: <9313.c132006197@nixpkgs.nixlore.dev>
In-Reply-To: <9313@nixpkgs.nixlore.dev>
References: <9313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9313#issuecomment-132006197
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for example, here's some output from journald that shows suspend triggering twice out of several lid closes

```
$ journalctl -b0 -u systemd-logind
-- Logs begin at Sat 2015-02-14 17:45:21 PST, end at Mon 2015-08-17 17:40:51 PDT. --
Aug 17 17:25:43 gurney systemd[1]: Starting Login Service...
Aug 17 17:25:43 gurney systemd-logind[675]: New seat seat0.
Aug 17 17:25:43 gurney systemd-logind[675]: Watching system buttons on /dev/input/event3 (Power Button)
Aug 17 17:25:43 gurney systemd-logind[675]: Watching system buttons on /dev/input/event6 (Video Bus)
Aug 17 17:25:43 gurney systemd-logind[675]: Watching system buttons on /dev/input/event1 (Lid Switch)
Aug 17 17:25:43 gurney systemd-logind[675]: Watching system buttons on /dev/input/event2 (Sleep Button)
Aug 17 17:25:43 gurney systemd-logind[675]: Watching system buttons on /dev/input/event4 (ThinkPad Extra Buttons)
Aug 17 17:25:43 gurney systemd[1]: Started Login Service.
Aug 17 17:25:47 gurney systemd-logind[675]: New session 1 of user anders.
Aug 17 17:26:06 gurney systemd-logind[675]: Lid closed.
Aug 17 17:26:09 gurney systemd-logind[675]: Lid opened.
Aug 17 17:26:18 gurney systemd-logind[675]: Lid closed.
Aug 17 17:26:20 gurney systemd-logind[675]: Lid opened.
Aug 17 17:39:43 gurney systemd-logind[675]: Lid closed.
Aug 17 17:39:43 gurney systemd-logind[675]: Suspending...
Aug 17 17:39:50 gurney systemd-logind[675]: Lid opened.
Aug 17 17:39:50 gurney systemd-logind[675]: Operation finished.
Aug 17 17:40:30 gurney systemd-logind[675]: Lid closed.
Aug 17 17:40:30 gurney systemd-logind[675]: Suspending...
Aug 17 17:40:35 gurney systemd-logind[675]: Lid opened.
Aug 17 17:40:35 gurney systemd-logind[675]: Operation finished.
Aug 17 17:40:47 gurney systemd-logind[675]: Lid closed.
Aug 17 17:40:51 gurney systemd-logind[675]: Lid opened.
```
