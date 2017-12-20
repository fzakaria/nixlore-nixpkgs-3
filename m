From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 18:42:27 +0000
Message-ID: <32866.c353147898@nixpkgs.nixlore.dev>
In-Reply-To: <32866@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#issuecomment-353147898
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From irc://irc.gnome.org#a11y:

> youpi	jtojnar: first check that spd-say works
> youpi	if not, no need to deal with orca :)
> youpi	possibly speech-dispatcher's autolaunch is not working for some reason
> youpi	if it doesn't speak "screen reader on", it's really a speech-dispatcher issue, not orca

They are right, speechd does not work: `env (nix-build -A speechd)/bin/spd-say "testing speechd"`
