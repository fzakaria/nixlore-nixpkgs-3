From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift service doesn't quite work
Date: Thu, 14 Dec 2023 15:34:11 +0000
Message-ID: <38216.c1856069255@nixpkgs.nixlore.dev>
In-Reply-To: <38216@nixpkgs.nixlore.dev>
References: <38216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38216#issuecomment-1856069255
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is from a long time ago when the graphical-sessions.target didn't exist (or wasn't working in NixOS, I don't remember exactly). This target is used to start services that require a running X server. You can check that redshift is now part of this target, so it will be started automatically:
```
λ systemctl --user list-dependencies graphical-session.target 
graphical-session.target
● ├─redshift.service
● └─basic.target
●   ├─paths.target
●   ├─sockets.target
●   │ ├─dbus.socket
●   │ ├─gpg-agent-ssh.socket
●   │ └─gpg-agent.socket
●   └─timers.target
```
If redshift is not starting for you, it must be another issue.
