From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux "crashes???" when konsole tab is closed
Date: Mon, 26 Feb 2018 12:13:22 +0000
Message-ID: <35415.c368481317@nixpkgs.nixlore.dev>
In-Reply-To: <35415@nixpkgs.nixlore.dev>
References: <35415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35415#issuecomment-368481317
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, well hooray for that ^_^.  Good to know.

Chasing that:

```
$ find -L /run/current-system -name "logind.conf"
/run/current-system/etc/systemd/logind.conf
/run/current-system/systemd/etc/systemd/logind.conf
```

One of which sets `KillUserProcesses=no` nicely and the other does not.  Hopefully/presumably the other is just an example/dead-end. Hmm.

-------------
EDIT1:
I admit I'm not really sure what's going on here, but poking at loginctl to try to see what it is reading from or what config it ends up with led me to try:
```
$ loginctl -p KillUserProcesses show-session
KillUserProcesses=yes
```
which seems problematic.

---------------
EDIT2:
Although /etc/systemd/logind.conf has the right thing.
