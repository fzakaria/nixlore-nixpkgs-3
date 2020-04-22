From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renewals fail due to DNS being unavailable during switch
Date: Wed, 22 Apr 2020 17:40:59 +0000
Message-ID: <85794.c617927435@nixpkgs.nixlore.dev>
In-Reply-To: <85794@nixpkgs.nixlore.dev>
References: <85794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85794#issuecomment-617927435
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relatedly it tried to restart `sshd.service` whilst I was connected and It printed:

```
Apr 22 19:04:13 arianvp.me systemd[1]: Stopping SSH Daemon...
Apr 22 19:04:13 arianvp.me systemd[1]: Stopping Flush Journal to Persistent Storage...
Apr 22 19:04:13 arianvp.me systemd[1]: sshd.service: Succeeded.
Apr 22 19:04:13 arianvp.me systemd[1]: Stopped SSH Daemon.
Apr 22 19:04:13 arianvp.me systemd[1]: sshd.service: Consumed 57min 50.309s CPU time, received 2.8G IP traffic, sent 782.9M IP traffic.
Apr 22 19:04:13 arianvp.me systemd[1]: sshd.service: Found left-over process 23396 (sshd) in control group while starting unit. Ignoring.
Apr 22 19:04:13 arianvp.me systemd[1]: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
Apr 22 19:04:13 arianvp.me systemd[1]: sshd.service: Found left-over process 23397 (sshd) in control group while starting unit. Ignoring.
Apr 22 19:04:13 arianvp.me systemd[1]: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
Apr 22 19:04:13 arianvp.me systemd[1]: sshd.service: Found left-over process 23398 (sshd) in control group while starting unit. Ignoring.
Apr 22 19:04:13 arianvp.me systemd[1]: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
Apr 22 19:04:13 arianvp.me systemd[1]: Starting SSH Daemon...

```

Which is useful because it didn't disconnect me whilst remotely applying; but also sounds like a bug in our service file?
