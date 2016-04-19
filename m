From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch default KDE to 5.5 Plasma.
Date: Tue, 19 Apr 2016 14:00:18 +0000
Message-ID: <14369.c211933673@nixpkgs.nixlore.dev>
In-Reply-To: <14369@nixpkgs.nixlore.dev>
References: <14369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14369#issuecomment-211933673
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I've yet to get KDE 5.5 working on my desktop.

That's a corner case, though. There's a bug somewhere in the intersection of (g-sync screen, tearless compositor via flipping, nvidia GPU) that makes the screen fail to update. KDE 4 allows me to turn off the flipping, which fixes it (at the cost of tearing); 5.5 has the same option, but it doesn't produce a working desktop for me.

What does "default KDE" mean in this context? `services.xserver.desktopManager.kde4.enable = true` will presumably keep selecting KDE 4, so I'm uncertain who'll be affected by this.
