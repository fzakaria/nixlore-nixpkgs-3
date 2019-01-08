From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Tue, 08 Jan 2019 06:09:58 +0000
Message-ID: <47059.c452186854@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-452186854
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, the logging is gone after having used the generate support log once (I might've had debugging on from an earlier install or something :man_shrugging: ).

> Mousepad should be preempted on Wayland as long as the XDG_SESSION_TYPE env variable is set properly.

Yeah, I noticed that there were guards in the code for this, so seeing `loading 'mousepad' plugin` was surprising. Managed to catch it in a support log:
```
GSConnect Version: 19
GSConnect Install: system
GJS: 15403
XDG_SESSION_TYPE: wayland
GDMSESSION: gnome
--------------------------------------------------------------------------------
-- Logs begin at Fri 2018-02-16 15:12:25 CET, end at Tue 2019-01-08 06:52:32 CET. --
jan. 08 06:52:03 org.gnome.Shell.Extensions.GSConnect[26154]: [/service/device.js:loadPlugin:760]: motorola: "loading 'mousepad' plugin"
jan. 08 06:52:03 org.gnome.Shell.desktop[4963]: syntax error: line 1 of stdin
jan. 08 06:52:03 org.gnome.Shell.desktop[4963]: Errors encountered in stdin; not compiled.
jan. 08 06:52:03 kernel: show_signal_msg: 8 callbacks suppressed
jan. 08 06:52:03 kernel: .daemon.js-wrap[26154]: segfault at c ip 00007f72d2e2529f sp 00007fffa3dc9a00 error 4 in libcaribou.so.0.0.0[7f72d2e19000+20000]
```
