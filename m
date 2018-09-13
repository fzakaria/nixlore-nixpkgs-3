From: "sterfield" <sterfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Sickbeard/Sickgear/Sickrage: Init and module
Date: Thu, 13 Sep 2018 17:56:31 +0000
Message-ID: <46607.c421096273@nixpkgs.nixlore.dev>
In-Reply-To: <46607@nixpkgs.nixlore.dev>
References: <46607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46607#issuecomment-421096273
X-GitHub-Login: sterfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I looked at systemd's documentation page and found lots of interesting stuff.

Here, `dynamicUser` will not help, as Sickbeard/Sickrage/whatever searches for a corresponding line in `/etc/passwd` at boot time, but we can only declare a simple `user` and let the system decides the uid/gid. There's no point (IMHO) to force a specific uid/gid. I did the code in my PR (https://github.com/NixOS/nixpkgs/pull/46340/files#diff-f653b9eaf598496872612beefd0cb752R39) (actually, I declared only `sickrage` as a user and `nogroup` as a group. We could create an option to create a group if there's a specific need.)

As for the `RuntimeDirectory`, it's by default under `/var/lib/sickrage` which is the correct place. The only drawback I can see is the user cannot specify a data directory, but I don't think it's a problem, as it's only the place where the config file and the db is stored.

And obviously, `RuntimeDirectory` is kept between services's runs.

EDIT : formatting and some clarification.
