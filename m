From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting nginx hangs forever
Date: Sun, 24 Jun 2018 13:09:55 +0000
Message-ID: <33172.c399755451@nixpkgs.nixlore.dev>
In-Reply-To: <33172@nixpkgs.nixlore.dev>
References: <33172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33172#issuecomment-399755451
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this still a problem with 18.03?

I can't tell yet, I have only upgraded these servers to 18.03 very recently and thus haven't collected much data on it yet.

> Did you manage to find a NixOS config that reliably reproduces this issue?

No.

I did get `Current command vanished from the unit file` just last month though (note this is also 17.09), across all machines:

```
Jun 14 07:57:13 node-1 systemd[1]: nginx.service: Current command vanished from the unit file, execution of the command list won't be resumed.
Jun 14 10:05:49 node-1 systemd[1]: nginx.service: Current command vanished from the unit file, execution of the command list won't be resumed.
```

```
Jun 14 07:57:13 node-2 systemd[1]: nginx.service: Current command vanished from the unit file, execution of the command list won't be resumed.
Jun 14 10:05:49 node-2 systemd[1]: nginx.service: Current command vanished from the unit file, execution of the command list won't be resumed.
```

```
Jun 14 07:57:13 node-3 systemd[1]: nginx.service: Current command vanished from the unit file, execution of the command list won't be resumed.
Jun 14 10:05:50 node-3 systemd[1]: nginx.service: Current command vanished from the unit file, execution of the command list won't be resumed.
```

Only `nginx.service` seems to emit this; this is the output of `journalctl | grep 'Current command'` on all machines in that setup.
