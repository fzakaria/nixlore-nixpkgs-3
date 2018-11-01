From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Thu, 01 Nov 2018 14:03:36 +0000
Message-ID: <49415.c435050229@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-435050229
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Job for `consul.service canceled.`

> This is a string that `systemctl stop` returns when it fails to stop the job

I can actually reproduce this part.

If I just type `systemctl stop consul` on my deployed system, I immediately get `Job for consul.service canceled.`

Afterwards `systemctl status consul` shows the service as running.

However, `journalctl` also shows that consul did get a stop command (`agent: Caught signal:  terminated`) and exited 1. But then it restarted (with `Starting consul.service...` before it).
