From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "systemctl list-unit-files" doesn't work
Date: Mon, 28 Apr 2014 22:51:20 +0000
Message-ID: <1083.c41624063@nixpkgs.nixlore.dev>
In-Reply-To: <1083@nixpkgs.nixlore.dev>
References: <1083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1083#issuecomment-41624063
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I think this is from http://cgit.freedesktop.org/systemd/systemd/tree/src/shared/install.c#n485 (in the find_symlinks function). There's a bunch of places where O_NOFOLLOW is done, it seems to me that removing it here could not fix things entirely.

It uses SYSTEM_CONFIG_UNIT_PATH to know where to look (via get_config_path), which the Makefile sets to $(pkgsysconfdir)/system. That could be set to /etc/static/ but then the whole configuration lives at /etc/static/systemd and not /etc/systemd which is unexpected.

Another option would be to dereference /etc/systemd/system, making it a real dir and copying the symlinks. Then it's a real directory and systemd should work unchanged.

One last approach is to symlink /etc/systemd elsewhere. Not sure which is preferable when system configs are rebuilt.
