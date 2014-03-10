From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/couchdb: fix stopping of service, by making it non-forking, a few other improvments
Date: Mon, 10 Mar 2014 14:17:50 +0000
Message-ID: <1911.c37186289@nixpkgs.nixlore.dev>
In-Reply-To: <1911@nixpkgs.nixlore.dev>
References: <1911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1911#issuecomment-37186289
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can systemd wait for opened listening socket?
On Mar 10, 2014 2:39 PM, "Mathijs Kwik" notifications@github.com wrote:

> I think it _is_ the usual flow. Allocate sockets / open files, all in the
> main process (as root), then fork (and drop privileges) to start serving.
> Even without privilege separation, I believe this is the normal forking
> flow.
> 
> non-forking isn't preferred in nixos. nixos uses systemd, systemd prefers
> anything but simple (the default) services, or no other units can safely
> depend upon it without polling/retrying/sleeping or other oldschool
> workarounds that slow down the bootprocess and make it fragile.
> 
> Arch Linux uses forking couchdb as well:
> https://projects.archlinux.org/svntogit/community.git/plain/trunk/couchdb.service?h=packages/couchdb
> 
> The logging/journal problem isn't nixos-specific either. Nixos doesn't do
> anything special, so this really is just a systemd thing. A quick look into
> systemd.exec(5) talks about the StandardOutput and StandardError options,
> with settings such as syslog, journal, journal+console. Probably setting
> those might help?
> 
> I'm not in favor of forking. I'm just against using simple. If you can
> switch to dbus or notify that's fine with me too.
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1911#issuecomment-37182425
> .
