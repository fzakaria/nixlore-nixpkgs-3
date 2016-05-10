From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce service: add noDesktop option
Date: Tue, 10 May 2016 03:56:36 +0000
Message-ID: <15024.c218053242@nixpkgs.nixlore.dev>
In-Reply-To: <15024@nixpkgs.nixlore.dev>
References: <15024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15024#issuecomment-218053242
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it's actually simpler -- `xfce4notifyd` has a D-Bus service, so it's auto-activated when a notification daemon is requested.

This cannot be generally workarounded in any simple way besides removing the package, I think. Given that I already need it to remove that one from the environment, I propose introducing this option to drop all such "run by default" packages, essentially moving to opt-in. This sounds simpler than automatic session generation, wouldn't break as there's no applications to run and also saves a little bit of space.
