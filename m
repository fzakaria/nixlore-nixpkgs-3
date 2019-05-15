From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Wed, 15 May 2019 13:13:57 +0000
Message-ID: <61321.c492648945@nixpkgs.nixlore.dev>
In-Reply-To: <61321@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#issuecomment-492648945
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > At this point I think it might be a safe way to do that in an automated fashion when switching to a new generation - before starting systemd-timesyncd.
> 
> Agreed. But what happens on rollback or when you manually boot an older gen?

As far as I can tell right now that migration would just work. The issue seems to be that a) systemd thinks the StateDirectory is set up and that systemd-timesyncd isn't allowed to follow symlinks anymore and thus fails on newer setups.

On the old setup I expect systemd to migrate the unit to the dynamic user setup or simple start fresh. Starting fresh isn't really tragic for this since as far as I can tell it just stores a timestamp that is used against going backwards in time. It is of course critical if you can't trust your time source. At the point of a rollback there isn't much more we can do. As they might roll back to any channel that has been released up until now.
