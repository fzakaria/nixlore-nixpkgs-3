From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular's PDF rendering is awful
Date: Thu, 03 Sep 2015 10:38:49 +0000
Message-ID: <6366.c137404944@nixpkgs.nixlore.dev>
In-Reply-To: <6366@nixpkgs.nixlore.dev>
References: <6366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6366#issuecomment-137404944
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I started systemsettings5; there the antialiasing was set as "system default", but after forcing it, I newly got subpixel rendering in konsole but not in okular PDFs.

It's probably messing with your `Xdefaults`. Try looking at `xrdb -query | grep Xft` before and after. (Logging out and back in should reset it.)

> BTW, icons aren't shown for me in the icon-view of systemsettings5

Since you aren't running KDE, there probably isn't an icon theme installed with all the icons it needs.

> settings from 4 isn't carried over

This is expected.
