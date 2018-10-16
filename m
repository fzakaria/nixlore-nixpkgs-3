From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: use buildFHSUserEnv; update to 1.13.9.5439
Date: Tue, 16 Oct 2018 11:47:38 +0000
Message-ID: <48506.c430206632@nixpkgs.nixlore.dev>
In-Reply-To: <48506@nixpkgs.nixlore.dev>
References: <48506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48506#issuecomment-430206632
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand why the data would be affected by the module changes. There's two things I can think about:
* the module rewrite - but it still stores data in the same place, so I don't see why it would be impacted?
* a plex upgrade that changes the DB in a way that isn't backward compatible -- given that we don't have any testing, this could have happened in the past, or maybe will never happen. It seems separate from the module rewrite.

The database also stores the media metadata. It seemed to work with and without your changes when I tested it - forward and backward. And if there were a login/logout, maybe it was the systemd unit restart (stores cookies in mem?)? If that's the only side effect, it seems small to me.
