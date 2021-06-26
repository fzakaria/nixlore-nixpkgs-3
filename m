From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Interactions of `restartIfChanged, reloadIfChanged, stopIfChanged` is fragile
Date: Sat, 26 Jun 2021 14:47:28 +0000
Message-ID: <49528.c869013411@nixpkgs.nixlore.dev>
In-Reply-To: <49528@nixpkgs.nixlore.dev>
References: <49528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49528#issuecomment-869013411
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm quite busy at the moment but I can report on my failed experiment using systemd-run like in https://github.com/NixOS/nixpkgs/issues/49528#issuecomment-748664218 (from what I can recall, I tried this several months ago)

when a service foo.service must be stopped, `systemd-run --property=Conflicts=foo.service` will fail to start. Apparently there is an internal property of jobs that tells what happens when there is a conflict with a running service, and normal systemd services behave differently from systemd-run jobs. So I gave up.

But I learned recently that one can create impure services by writing somewhere in /run instead of /etc/systemd. `nixos-rebuild` could write a new service with a unique name to /run. it would conflict with services which must be stopped. If the name is unique, there is no need to `systemctl daemon-reload` to start it if I understand correctly.
