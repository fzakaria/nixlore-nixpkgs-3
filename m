From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent module: run in foreground as upstream recommends
Date: Wed, 27 Apr 2016 03:28:00 +0000
Message-ID: <14994.c214960395@nixpkgs.nixlore.dev>
In-Reply-To: <14994@nixpkgs.nixlore.dev>
References: <14994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14994#issuecomment-214960395
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking about this earlier, and in general (regardless of `simple` or `forking`), wouldn't it make sense to ship an extremely small helper binary that can either probe a port, socket or check for the presence of a file and simply `exit(0);` when it appears and just sleep in-between in increments. 

This could be executed as a Post action for pretty much all the services as without a code review for every service, there is really no way to know if a particular service is ready.

The other way to approach this is to simply say - I don't care. Services can come and go, so if you are depending on a service, you also need to gracefully be able to deal with it not being there and simply try again a bit later. Systemd should be restarting any failed services, but there will be a window where that service is not ready. I must admit, I'm leaning towards this...
