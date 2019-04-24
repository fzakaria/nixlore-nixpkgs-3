From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.7.6 -> 1.8.0
Date: Wed, 24 Apr 2019 05:45:37 +0000
Message-ID: <60014.c486076763@nixpkgs.nixlore.dev>
In-Reply-To: <60014@nixpkgs.nixlore.dev>
References: <60014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60014#issuecomment-486076763
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this breaks with databases other than sqlite right now, but I'm not 100% sure.

gogs and gitea have *always* had the promise that "it's just a binary that you run and you don't have to care". Both for running and upgrading. Hence they kinda promise that they will migrate the database as well, otherwise the upgrades wouldn't be smooth as they promise.

I know that we once did an upgrade of gitea in a backport, and one user got upset because it broke because of locales that we copied to the statedir, so with the upgrades the user had the wrong locales. This was fixed in a098cc98d9da60692cb41d5f3f417708de00a9e4 so we put the symlink to the currently running versions locales in the statedir. So the locales won't ever break again on upgrades.

So I think it would be smooth to backport this.
