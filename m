From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add volume and cd events to acpid configuration
Date: Mon, 18 Jan 2016 18:35:46 +0000
Message-ID: <12441.c172618498@nixpkgs.nixlore.dev>
In-Reply-To: <12441@nixpkgs.nixlore.dev>
References: <12441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12441#issuecomment-172618498
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For power management, `acpid` can indeed be replaced with `systemd-logind`, but not for some other events (like audio ones), as far as I know.
Delegating this feature to the desktop environment (e.g. with `xbindkeys`) means that headless configurations won't benefit from it, and that sounds unacceptable to me.

Yes, there are many other events handled by `acpid` and not included in this pull request. Yet I believe this change can be useful to many users. The original module was very incomplete, it is now less incomplete, isn't that a good thing ? :)
