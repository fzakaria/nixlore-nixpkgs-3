From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild causes sudo to be required to adjust screen brightness
Date: Wed, 19 Sep 2018 20:34:38 +0000
Message-ID: <14168.c422948774@nixpkgs.nixlore.dev>
In-Reply-To: <14168@nixpkgs.nixlore.dev>
References: <14168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14168#issuecomment-422948774
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was hit by this too.

The most straightforward way to fix that would be:
- define a common place where gnome-setting-daemon executable lives (maybe some `/run/share/gsd`?)
- patch https://github.com/GNOME/gnome-settings-daemon/blob/800116f344fdf0ce3ee7f1ab5aa9403366fd58d3/plugins/power/org.gnome.settings-daemon.plugins.power.policy.in.in#L28 to respect that directory (probably only when package is used in NixOS)
- symlink gnome-setting-daemon there in an activation script (I hope polkit can resolve symlinks)
- amend Autostart files in gnome-settings-daemon to launch stuff from that common place

If we don't want (cannot) restart gsd-power (just like don't want/cannot restart gnome-session), we should add some hacks here...
