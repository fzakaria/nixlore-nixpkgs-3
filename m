From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: don't conflict with plymouth-quit
Date: Mon, 28 Sep 2020 12:11:33 +0000
Message-ID: <71065.c699967693@nixpkgs.nixlore.dev>
In-Reply-To: <71065@nixpkgs.nixlore.dev>
References: <71065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71065#issuecomment-699967693
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to figure out what was really going on here:

`switch-to-configuration` tries to start all active targets with a command like `systemctl start -- basic.target bluetooth.target cryptsetup.target getty.target graphical.target local-fs.target machines.target multi-user.target network-interfaces.target network-online.target paths.target remote-fs.target slices.target sockets.target sound.target swap.target sysinit.target timers.target virt-guest-shutdown.target`.

Because `multi-user.target` wants `plymouth-quit.service`, and `display-manager.service` conflicts `plymouth-quit.service`, this results in `display-manager.service` being stopped so `plymouth-quit.service` can start. This happens even though `graphical.target` wants `display-manager.service`.

The same catastrophe can be reproduced on Fedora: `systemctl start graphical.target multi-user.target` destroys the graphical session. This questionable behavior was noted in a [comment on RHBZ #708537](https://bugzilla.redhat.com/show_bug.cgi?id=708537#c18), with no apparent resolution.

This feels like a systemd bug. But I also wonder if `switch-to-configuration` really wants to be trying to start so many targets in the first place?

One workaround would be for `nixos/gdm` to remove `plymouth-quit.service` from `multi-user.target` (`systemd.services.plymouth-quit.wantedBy = lib.mkForce []`).
