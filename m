From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Wed, 11 Sep 2019 11:04:09 +0000
Message-ID: <61321.c530332019@nixpkgs.nixlore.dev>
In-Reply-To: <61321@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#issuecomment-530332019
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 2019-09-11 at 03:56 -0700, Jörg Thalheim wrote:
> I still see my systemd user session, both the process as well as the
> dbus session - systemctl currently does not connect to those...

Ths is indeed odd. I can connect to mine just fine:

```
$ systemctl --user status timers.target 
● timers.target - Timers
   Loaded: loaded (/nix/store/niw0jbw29x0rg85m7z8j5gll16y37g5n-systemd-
242/example/systemd/user/timers.target; static; vendor preset: enabled)
   Active: active since Tue 2019-09-10 00:04:14 CEST; 1 day 12h ago
     Docs: man:systemd.special(7)
```

Can you check what `strace -s 1500 -e connect,recvmsg,sendmsg --
systemctl --user status timers.target` produces?
