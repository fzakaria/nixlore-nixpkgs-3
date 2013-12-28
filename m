From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add kippo SSH honeypot service.
Date: Sat, 28 Dec 2013 23:55:52 +0000
Message-ID: <1407.c31307764@nixpkgs.nixlore.dev>
In-Reply-To: <1407@nixpkgs.nixlore.dev>
References: <1407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1407#issuecomment-31307764
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker : the config can be done like that, but the weird stuff is the filesystem (fs.pickle), data, utils, txtcmds, etc. It ends up being a lot of files and directories that should be editable and not in the read-only store.  That's why I decided to put much of it into /var/log and /var/lib, editable by the kippo user and group.

Or were you talking about just moving kippo.cfg to etc?  That should be much easier.
