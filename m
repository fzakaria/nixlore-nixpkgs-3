From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd 233
Date: Mon, 05 Jun 2017 09:06:35 +0000
Message-ID: <24497.c306140106@nixpkgs.nixlore.dev>
In-Reply-To: <24497@nixpkgs.nixlore.dev>
References: <24497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24497#issuecomment-306140106
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 233 being merged in dfebb66f65 and using the ```hybrid``` control group mode by default, ```systemd-run --user --scope``` is now broken:

```
$ systemd-run --user --scope ls
Job for run-r10fe931d0f274e928de3e0f1ee904bdd.scope failed.
See "systemctl status run-r10fe931d0f274e928de3e0f1ee904bdd.scope" and "journalctl -xe" for details.

Jun 05 17:03:57 mildred systemd[1665]: run-r10fe931d0f274e928de3e0f1ee904bdd.scope: Failed to add PIDs to scope's control group: Permission denied
Jun 05 17:03:57 mildred systemd[1665]: Failed to start /run/current-system/sw/bin/ls.
```
