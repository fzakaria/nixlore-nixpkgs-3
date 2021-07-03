From: "gadtfly" <gadtfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALSA restore udev rule not working
Date: Sat, 03 Jul 2021 22:25:52 +0000
Message-ID: <54387.c873478703@nixpkgs.nixlore.dev>
In-Reply-To: <54387@nixpkgs.nixlore.dev>
References: <54387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54387#issuecomment-873478703
X-GitHub-Login: gadtfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently grappling with this.

* According to the manpage for `udevadm`, possible "actions"/"types of event" are: `add` `remove` `change` `move` `online` `offline` `bind` `unbind`

* The [udev rule installed by `alsa-utils`](https://github.com/alsa-project/alsa-utils/blob/master/alsactl/90-alsa-restore.rules.in#L1) is written to trigger on `add`

* `udevadm test` does not run the things specified in the rules, it only shows you what *would* run

  By default, it tests actions with `add`

  When I run `sudo udevadm test /sys/devices/pci0000:00/0000:00:1b.0/sound/card0/controlC0`, I get a similar output to what @lopsided98 pasted above, with a line indicating that `alsactl restore` would run

* `udevadm trigger` *does* run the things specified in the rules

  By default, it triggers actions with `change` (not `add`)

  When I run `sudo udevadm trigger` (not necessary to specify a particular thing, it just triggers everything), checking `alsamixer` reflects that `alsactl restore` has not run

  When I run `sudo udevadm trigger --action add`, checking `alsamixer` reflects that `alsactl restore` *has* run (ie, it worked, and the volume is restored to the previously saved state)
