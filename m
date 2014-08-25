From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] S6
Date: Mon, 25 Aug 2014 23:59:02 +0000
Message-ID: <3725.c53354622@nixpkgs.nixlore.dev>
In-Reply-To: <3725@nixpkgs.nixlore.dev>
References: <3725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3725#issuecomment-53354622
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for "user services", not exactly sure what you mean, but I have a "s6.plist" so that launchd starts `s6-svscan` running with a scan directory of `~/services`.  I did this setup manually (yes, launchd starting s6... but at least after that first step my service configurations are cross-platform).

If you wanted, say, a system wide instance of `s6-svscan` to start per-user services, I imagine it's possible to setup something like [systemd --user](https://wiki.archlinux.org/index.php/Systemd/User), but it would be a significant configuration effort.
