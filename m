From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Sat, 25 May 2019 15:41:53 +0000
Message-ID: <61923.c495927701@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-495927701
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's on my todo list to move several self-hosted services (including gitea) from sqlite to postgresql.
> I'll probably have sufficient time this weekend, then I'd test the setup with this patch :)

@Ma27 That would be great. I haven't completely convinced myself this won't break existing `postgresql` installs, so if you migrate from `sqlite` to `postgresql` and *then* upgrade to this module that would be awesome. Please note that depending on if you're running master or not you may have to modify the `database.socket` value as it could either be in `/tmp` or `/run/postgresql`.
