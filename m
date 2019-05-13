From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infra-arcana: init at unstable-2019-04-22
Date: Mon, 13 May 2019 12:12:23 +0000
Message-ID: <61360.c491797270@nixpkgs.nixlore.dev>
In-Reply-To: <61360@nixpkgs.nixlore.dev>
References: <61360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61360#issuecomment-491797270
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, after the earlier IRC discussion I ended up changing this to track `master` instead of the stable version, since there are many improvements. The developer lists `master` as the intended GA version on his website, so this is a supported way of running. The build process has changed since the last stable release.

I'm still using graphicsmagick to generate the PNG icons, which I will work to fix upstream.

I've discovered a bigger problem, however. The game expects the `user` directory to be writable for storing save files, preferences etc. There's no provision for having this directory exist per-user at all. This is a bigger thing to fix - basically adding XDG user directory support. I may look into working on this, but I'll need to talk to the developer to see if he's even interested first.

I guess this PR should be closed for now, and I can reopen it if/when the upstream changes have happened?
