From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd user services shouldn't run as root and other "non-interactive" users
Date: Sat, 28 Oct 2017 08:17:47 +0000
Message-ID: <30712.c340159035@nixpkgs.nixlore.dev>
In-Reply-To: <30712@nixpkgs.nixlore.dev>
References: <30712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30712#issuecomment-340159035
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> having something like a users option, where you could define the users to run the service for

That makes sense, but is really just the mechanics of it. What would be the use case for running ```syncthing``` or ```keybase``` as root?

> By the way, shouldn't all systemd.user.services only run for non-root users anyway?

That's what I would say although services ```wantedBy = [ "graphical-session.target" ];``` do not require handling as that target should never be started by root in the first place.
